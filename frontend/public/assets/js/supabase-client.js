// LegalLens - Supabase client + session helpers
// The Supabase URL + anon key are fetched from the backend /api/config

const BACKEND_URL = ''; // same-origin: /api routes are proxied to the backend by ingress

let _supabase = null;
let _profile = null;
let _ready = null;

export async function getSupabase() {
  if (_supabase) return _supabase;
  if (!_ready) {
    _ready = (async () => {
      const res = await fetch(`${BACKEND_URL}/api/config`);
      const cfg = await res.json();
      const { createClient } = await import('https://esm.sh/@supabase/supabase-js@2.45.4');
      _supabase = createClient(cfg.supabase_url, cfg.supabase_anon_key, {
        auth: { persistSession: true, autoRefreshToken: true, storage: window.localStorage, storageKey: 'legallens-auth' }
      });
      return _supabase;
    })();
  }
  await _ready;
  return _supabase;
}

export async function getSession() {
  const sb = await getSupabase();
  const { data } = await sb.auth.getSession();
  return data.session;
}

export async function requireAuth(redirect = '/login.html') {
  const s = await getSession();
  if (!s) { window.location.href = redirect; return null; }
  return s;
}

export async function getProfile(force = false) {
  if (_profile && !force) return _profile;
  const sb = await getSupabase();
  const s = await getSession();
  if (!s) return null;
  const { data, error } = await sb.from('profiles').select('*').eq('id', s.user.id).maybeSingle();
  if (error) console.warn('profile fetch err', error);
  _profile = data;
  return data;
}

export async function requireProfileCompleted() {
  const p = await getProfile();
  if (!p) { window.location.href = '/login.html'; return null; }
  if (!p.profile_completed) { window.location.href = '/profile-setup.html'; return null; }
  return p;
}

export async function signOut() {
  const sb = await getSupabase();
  await sb.auth.signOut();
  _profile = null;
  window.location.href = '/login.html';
}

export function toast(msg, type = 'info') {
  const el = document.createElement('div');
  el.className = `toast ${type}`;
  el.textContent = msg;
  document.body.appendChild(el);
  setTimeout(() => el.remove(), 3500);
}

export function initials(name) {
  return (name || '?').split(' ').filter(Boolean).slice(0, 2).map(s => s[0].toUpperCase()).join('');
}

export function fmtDate(iso) {
  if (!iso) return '';
  const d = new Date(iso);
  return d.toLocaleDateString('en-IN', { day: 'numeric', month: 'short', year: 'numeric' });
}
