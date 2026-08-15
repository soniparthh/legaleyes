-- Seed data for LegalLens (idempotent)

-- Categories
insert into public.categories (name, slug, description, icon, sort_order) values
  ('Constitutional Law','constitutional-law','Fundamentals of the Indian Constitution','scale-balanced',1),
  ('Criminal Law','criminal-law','IPC, CrPC and criminal jurisprudence','gavel',2),
  ('Contract Law','contract-law','Indian Contract Act and modern contracts','file-contract',3),
  ('Corporate Law','corporate-law','Companies Act, LLP and corporate governance','building',4),
  ('Intellectual Property','intellectual-property','Patents, trademarks, copyrights','lightbulb',5),
  ('Family Law','family-law','Marriage, divorce, custody, inheritance','users',6),
  ('Cyber Law','cyber-law','IT Act and cybercrime jurisprudence','shield',7),
  ('Tax Law','tax-law','Income tax, GST and direct/indirect taxation','coins',8)
on conflict (slug) do nothing;

-- Book categories
insert into public.book_categories (name, slug) values
  ('Bare Acts','bare-acts'),
  ('Commentaries','commentaries'),
  ('Case Compendiums','case-compendiums'),
  ('Study Guides','study-guides')
on conflict (slug) do nothing;

-- Sample books
insert into public.books (title, author, description, cover_url, category_id, downloadable) values
  ('The Constitution of India','Govt. of India','Complete text of the Constitution with amendments','https://images.unsplash.com/photo-1589829085413-56de8ae18c73?w=400', (select id from public.book_categories where slug='bare-acts'), true),
  ('Indian Penal Code, 1860','Govt. of India','The comprehensive criminal code of India','https://images.unsplash.com/photo-1450101499163-c8848c66ca85?w=400', (select id from public.book_categories where slug='bare-acts'), true),
  ('Contract Act Commentary','Pollock & Mulla','Authoritative commentary on the Indian Contract Act','https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=400', (select id from public.book_categories where slug='commentaries'), true),
  ('Landmark Judgments','Supreme Court Reports','Curated collection of landmark Supreme Court judgments','https://images.unsplash.com/photo-1589994965851-a8f479c573a9?w=400', (select id from public.book_categories where slug='case-compendiums'), true)
on conflict do nothing;

-- Sample courses (instructor_id null for now; superadmin owns)
do $$
declare cat_const uuid; cat_crim uuid; cat_ip uuid; cat_cyber uuid;
        c1 uuid; c2 uuid; c3 uuid; c4 uuid;
begin
  select id into cat_const from public.categories where slug='constitutional-law';
  select id into cat_crim from public.categories where slug='criminal-law';
  select id into cat_ip from public.categories where slug='intellectual-property';
  select id into cat_cyber from public.categories where slug='cyber-law';

  insert into public.courses (title, slug, description, cover_url, category_id, level, duration_minutes, status)
  values ('Fundamentals of the Indian Constitution','fundamentals-indian-constitution','A deep dive into fundamental rights, directive principles, and the structure of the Indian Constitution.','https://images.unsplash.com/photo-1568992688065-536aad8a12f6?w=800', cat_const, 'beginner', 240, 'published')
  on conflict (slug) do nothing returning id into c1;
  if c1 is null then select id into c1 from public.courses where slug='fundamentals-indian-constitution'; end if;

  insert into public.courses (title, slug, description, cover_url, category_id, level, duration_minutes, status)
  values ('Criminal Procedure Deep Dive','criminal-procedure-deep-dive','Understanding CrPC from FIR to trial to appeal.','https://images.unsplash.com/photo-1505663912202-ac22d4cb3707?w=800', cat_crim, 'intermediate', 360, 'published')
  on conflict (slug) do nothing returning id into c2;
  if c2 is null then select id into c2 from public.courses where slug='criminal-procedure-deep-dive'; end if;

  insert into public.courses (title, slug, description, cover_url, category_id, level, duration_minutes, status)
  values ('Trademarks & Brand Protection','trademarks-brand-protection','Trademark law, registration, opposition and infringement.','https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?w=800', cat_ip, 'beginner', 180, 'published')
  on conflict (slug) do nothing returning id into c3;
  if c3 is null then select id into c3 from public.courses where slug='trademarks-brand-protection'; end if;

  insert into public.courses (title, slug, description, cover_url, category_id, level, duration_minutes, status)
  values ('Cyber Law & IT Act','cyber-law-it-act','A practical guide to the IT Act 2000 and cybercrime jurisprudence.','https://images.unsplash.com/photo-1550751827-4bd374c3f58b?w=800', cat_cyber, 'intermediate', 300, 'published')
  on conflict (slug) do nothing returning id into c4;
  if c4 is null then select id into c4 from public.courses where slug='cyber-law-it-act'; end if;

  -- Lessons for c1 (Constitution)
  insert into public.lessons (course_id, title, description, video_url, duration_minutes, sort_order) values
    (c1,'Preamble & Salient Features','Introduction to the preamble and structure','https://www.youtube.com/embed/dQw4w9WgXcQ',25,1),
    (c1,'Fundamental Rights (Part III)','Detailed analysis of Articles 12 to 35','https://www.youtube.com/embed/dQw4w9WgXcQ',45,2),
    (c1,'Directive Principles','Part IV of the Constitution and its relevance','https://www.youtube.com/embed/dQw4w9WgXcQ',35,3),
    (c1,'Amendments & Basic Structure','Kesavananda Bharati and the doctrine','https://www.youtube.com/embed/dQw4w9WgXcQ',40,4)
  on conflict do nothing;

  insert into public.lessons (course_id, title, description, video_url, duration_minutes, sort_order) values
    (c2,'FIR & Investigation','From complaint to charge-sheet','https://www.youtube.com/embed/dQw4w9WgXcQ',30,1),
    (c2,'Bail Jurisprudence','Types of bail and landmark judgments','https://www.youtube.com/embed/dQw4w9WgXcQ',40,2),
    (c2,'Trial & Evidence','Framing of charges to verdict','https://www.youtube.com/embed/dQw4w9WgXcQ',45,3)
  on conflict do nothing;

  insert into public.lessons (course_id, title, description, video_url, duration_minutes, sort_order) values
    (c3,'What is a Trademark?','Definition, marks, distinctiveness','https://www.youtube.com/embed/dQw4w9WgXcQ',20,1),
    (c3,'Registration Process','Filing, examination and opposition','https://www.youtube.com/embed/dQw4w9WgXcQ',30,2),
    (c3,'Infringement & Remedies','Civil and criminal remedies','https://www.youtube.com/embed/dQw4w9WgXcQ',25,3)
  on conflict do nothing;

  insert into public.lessons (course_id, title, description, video_url, duration_minutes, sort_order) values
    (c4,'Overview of the IT Act','Structure and scope of the IT Act 2000','https://www.youtube.com/embed/dQw4w9WgXcQ',25,1),
    (c4,'Cyber Offences','Common offences and penalties','https://www.youtube.com/embed/dQw4w9WgXcQ',35,2),
    (c4,'Data Protection & DPDP Act','India''s new data protection law','https://www.youtube.com/embed/dQw4w9WgXcQ',40,3)
  on conflict do nothing;

  -- Quizzes
  insert into public.quizzes (course_id, title, passing_score, questions) values
    (c1,'Constitution Quiz',70,'[
      {"q":"Who is called the Father of the Indian Constitution?","options":["Nehru","B.R. Ambedkar","Rajendra Prasad","Sardar Patel"],"answer":1},
      {"q":"How many Fundamental Rights are enshrined in the Constitution?","options":["5","6","7","8"],"answer":1},
      {"q":"The Preamble was amended by which Amendment?","options":["24th","42nd","44th","73rd"],"answer":1},
      {"q":"Basic Structure Doctrine was established in which case?","options":["Golaknath","Kesavananda Bharati","Minerva Mills","Maneka Gandhi"],"answer":1},
      {"q":"Which Article guarantees Right to Equality?","options":["Article 14","Article 19","Article 21","Article 32"],"answer":0}
    ]'::jsonb),
    (c3,'Trademark Basics',70,'[
      {"q":"What is a trademark?","options":["A signature","A distinctive sign identifying goods/services","A patent","A copyright"],"answer":1},
      {"q":"Which act governs trademarks in India?","options":["Trade Marks Act 1999","Copyright Act 1957","Patents Act 1970","Designs Act 2000"],"answer":0},
      {"q":"How long is a trademark valid?","options":["5 years","7 years","10 years","20 years"],"answer":2}
    ]'::jsonb)
  on conflict do nothing;

end $$;
