// Shared layout: renders sidebar + topbar into containers on any authed page.
import { getProfile, signOut, initials } from './supabase-client.js';

const NAV = [
  { section: 'Platform', items: [
    { href: '/dashboard.html', label: 'Dashboard', icon: '🏠', testid: 'nav-dashboard' },
    { href: '/legallearn/', label: 'LegalLearn', icon: '📚', testid: 'nav-legallearn' },
    { href: '/legalconnect/', label: 'LegalConnect', icon: '🤝', testid: 'nav-legalconnect' },
    { href: '/legaldesk/', label: 'LegalDesk', icon: '💬', testid: 'nav-legaldesk' },
    { href: '/library/', label: 'Library', icon: '📖', testid: 'nav-library' },
  ]},
  { section: 'You', items: [
    { href: '/profile.html', label: 'Profile', icon: '👤', testid: 'nav-profile' },
    { href: '/notifications.html', label: 'Notifications', icon: '🔔', testid: 'nav-notifications' },
    { href: '/settings.html', label: 'Settings', icon: '⚙️', testid: 'nav-settings' },
  ]},
];

export async function renderShell({ active = '' } = {}) {
  const profile = await getProfile();
  // Sidebar
  const sidebarEl = document.getElementById('sidebar');
  if (sidebarEl) {
    sidebarEl.innerHTML = `
      <a href="/dashboard.html" class="brand" data-testid="brand-link">
        <span class="brand-mark">LL</span>
        <span class="brand-name">LegalLens</span>
      </a>
      ${NAV.map(sec => `
        <div class="nav-section">
          <div class="label">${sec.section}</div>
          ${sec.items.map(it => `
            <a href="${it.href}" class="nav-link ${active === it.href || (active && it.href !== '/' && active.startsWith(it.href)) ? 'active' : ''}" data-testid="${it.testid}">
              <span>${it.icon}</span><span>${it.label}</span>
            </a>
          `).join('')}
        </div>
      `).join('')}
      ${profile && profile.role === 'superadmin' ? `
        <div class="nav-section">
          <div class="label">Admin</div>
          <a href="/superadmin/" class="nav-link" data-testid="nav-superadmin"><span>🛡️</span><span>SuperAdmin</span></a>
        </div>` : ''}
      <div class="nav-section">
        <a href="#" id="logout-link" class="nav-link" data-testid="nav-logout"><span>↩</span><span>Logout</span></a>
      </div>
    `;
    document.getElementById('logout-link').addEventListener('click', (e) => { e.preventDefault(); signOut(); });
  }

  // Topbar
  const topEl = document.getElementById('topbar');
  if (topEl && profile) {
    topEl.innerHTML = `
      <div class="search"></div>
      <div class="actions">
        <a href="/notifications.html" class="bell" data-testid="topbar-bell" title="Notifications">🔔<span class="badge-dot hidden" id="notif-dot"></span></a>
        <a href="/profile.html" class="avatar" data-testid="topbar-avatar">${profile.avatar_url ? `<img src="${profile.avatar_url}" alt="">` : initials(profile.full_name || profile.email)}</a>
      </div>
    `;
    // Load unread notif count
    try {
      const { getSupabase } = await import('./supabase-client.js');
      const sb = await getSupabase();
      const { count } = await sb.from('notifications').select('*', { count: 'exact', head: true }).eq('user_id', profile.id).eq('read', false);
      if (count && count > 0) document.getElementById('notif-dot').classList.remove('hidden');
    } catch(e) {}
  }
}
