-- Since For All: Full-year courses for Preparatory Grade 3 only.
-- Run once in Supabase SQL Editor.
alter table public.courses
  add column if not exists original_price numeric(10,2),
  add column if not exists is_full_year boolean not null default false;

do $$
begin
  update public.courses
  set title='كورس العام الكامل - الصف الثالث الإعدادي',
      description='الكورس الكامل للعام الدراسي للصف الثالث الإعدادي - المسار العام.',
      price=410, original_price=650,
      thumbnail_url='assets/chemistry.webp',
      status='published', is_demo=false, is_full_year=true
  where stage='prep' and grade=3 and track='general' and is_full_year=true;
  if not found then
    insert into public.courses(title,description,price,original_price,thumbnail_url,stage,grade,track,status,is_demo,is_full_year)
    values('كورس العام الكامل - الصف الثالث الإعدادي','الكورس الكامل للعام الدراسي للصف الثالث الإعدادي - المسار العام.',410,650,'assets/chemistry.webp','prep',3,'general','published',false,true);
  end if;

  update public.courses
  set title='Full-Year Course - Grade 9 (Languages)',
      description='Complete full-year learning course for Preparatory Grade 3 - Languages Track.',
      price=530, original_price=860,
      thumbnail_url='assets/physics.webp',
      status='published', is_demo=false, is_full_year=true
  where stage='prep' and grade=3 and track='languages' and is_full_year=true;
  if not found then
    insert into public.courses(title,description,price,original_price,thumbnail_url,stage,grade,track,status,is_demo,is_full_year)
    values('Full-Year Course - Grade 9 (Languages)','Complete full-year learning course for Preparatory Grade 3 - Languages Track.',530,860,'assets/physics.webp','prep',3,'languages','published',false,true);
  end if;
end $$;
