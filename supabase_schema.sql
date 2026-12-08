-- Hospital Easy Guide AI: database + login/signup (Supabase / PostgreSQL)
-- Run this whole file in Supabase > SQL Editor.
-- Privacy: store ward/bed codes and medicine schedules only, never patient names,
-- phone numbers or records. Check local data-protection rules before any real use.

create extension if not exists pgcrypto;

-- 1. Users (linked to Supabase Auth login/signup)
create table profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  role text not null default 'visitor' check (role in ('admin','nurse','caregiver','visitor')),
  preferred_lang text not null default 'en' check (preferred_lang in ('en','ta','hi','te','ml')),
  created_at timestamptz not null default now()
);

-- New signups become 'visitor'. Only an admin can promote someone to staff.
create or replace function handle_new_user() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  insert into profiles (id, full_name) values (new.id, new.raw_user_meta_data->>'full_name');
  return new;
end $$;
create trigger on_auth_user_created after insert on auth.users
  for each row execute function handle_new_user();

-- 2. Directory with translations (add a language = add rows, no code change)
create table departments (
  id text primary key,
  floor smallint not null,
  room_code text not null,
  active boolean not null default true
);
create table department_translations (
  dept_id text references departments(id) on delete cascade,
  lang text not null check (lang in ('en','ta','hi','te','ml')),
  name text not null,
  reply text not null,
  primary key (dept_id, lang)
);

-- 3. Medicine reminders (times only; dose text copied exactly from prescription)
create table medication_reminders (
  id uuid primary key default gen_random_uuid(),
  ward_bed_code text not null,
  medicine_name text not null,
  dose_text text,
  times time[] not null,
  active boolean not null default true,
  created_by uuid references profiles(id),
  created_at timestamptz not null default now()
);
create table medication_logs (
  id bigserial primary key,
  reminder_id uuid not null references medication_reminders(id) on delete cascade,
  scheduled_for timestamptz not null,
  given_at timestamptz,
  given_by uuid references profiles(id),
  unique (reminder_id, scheduled_for)
);

-- 4. Bed-care checkup plans and completed checkups
create table bed_care_plans (
  id uuid primary key default gen_random_uuid(),
  ward_bed_code text not null,
  interval_hours smallint not null check (interval_hours between 1 and 12),
  created_by uuid references profiles(id),
  created_at timestamptz not null default now()
);
create table checkups (
  id uuid primary key default gen_random_uuid(),
  plan_id uuid not null references bed_care_plans(id) on delete cascade,
  done_by uuid references profiles(id),
  done_at timestamptz not null default now(),
  tasks_done jsonb not null default '[]'
);

-- 5. Audit trail for who changed what
create table audit_log (
  id bigserial primary key,
  actor uuid references profiles(id),
  action text not null,
  entity text not null,
  entity_id text,
  at timestamptz not null default now()
);

-- Helper: is the current user staff?
create or replace function is_staff() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from profiles where id = auth.uid() and role in ('admin','nurse','caregiver'))
$$;

-- Row-level security
alter table profiles enable row level security;
alter table departments enable row level security;
alter table department_translations enable row level security;
alter table medication_reminders enable row level security;
alter table medication_logs enable row level security;
alter table bed_care_plans enable row level security;
alter table checkups enable row level security;
alter table audit_log enable row level security;

create policy "own profile read"   on profiles for select using (id = auth.uid());
create policy "own profile update" on profiles for update using (id = auth.uid()) with check (id = auth.uid());
-- Users may edit their name and language only. Roles change through the service role / admin dashboard.
revoke update on profiles from authenticated;
grant update (full_name, preferred_lang) on profiles to authenticated;

-- Directory is public read (visitors can use the guide without logging in)
create policy "public read departments" on departments for select using (true);
create policy "public read translations" on department_translations for select using (true);
create policy "staff edit departments" on departments for all using (is_staff()) with check (is_staff());
create policy "staff edit translations" on department_translations for all using (is_staff()) with check (is_staff());

-- Clinical-adjacent data: staff only
create policy "staff medications" on medication_reminders for all using (is_staff()) with check (is_staff());
create policy "staff med logs"    on medication_logs for all using (is_staff()) with check (is_staff());
create policy "staff bed plans"   on bed_care_plans for all using (is_staff()) with check (is_staff());
create policy "staff checkups"    on checkups for all using (is_staff()) with check (is_staff());
create policy "staff read audit"  on audit_log for select using (is_staff());
create policy "staff write audit" on audit_log for insert with check (is_staff());

-- Sample directory (fictional data, replace with verified hospital data)
insert into departments (id, floor, room_code) values
  ('registration',0,'01'),('emergency',0,'02'),('doctor',1,'05'),
  ('pharmacy',1,'06'),('laboratory',2,'10'),('scan',2,'11');
insert into department_translations (dept_id, lang, name, reply) values
  ('registration','en','Registration','Please go to the Ground Floor, Room one. Look for the Registration sign.'),
  ('registration','ta','பதிவு','தரைத் தளத்தில், அறை ஒன்றுக்குச் செல்லுங்கள். பதிவு என்ற பலகையைப் பாருங்கள்.'),
  ('registration','hi','पंजीकरण','कृपया भूतल पर, कमरा एक में जाएँ। पंजीकरण का साइन देखें।'),
  ('emergency','en','Emergency','Please contact hospital staff immediately. The Emergency Department is on the Ground Floor, Room two.'),
  ('emergency','ta','அவசர சிகிச்சை','உடனடியாக மருத்துவமனை ஊழியரை அணுகவும். அவசர சிகிச்சைப் பிரிவு தரைத் தளம், அறை இரண்டில் உள்ளது.'),
  ('emergency','hi','आपातकाल','कृपया तुरंत अस्पताल स्टाफ़ से संपर्क करें। आपातकाल विभाग भूतल पर, कमरा दो में है।'),
  ('doctor','en','Doctor','Please go to the First Floor, Room five.'),
  ('doctor','ta','மருத்துவர்','முதல் தளத்தில், அறை ஐந்துக்குச் செல்லுங்கள்.'),
  ('doctor','hi','डॉक्टर','कृपया पहली मंज़िल पर, कमरा पाँच में जाएँ।'),
  ('pharmacy','en','Pharmacy','Please go to the First Floor, Room six.'),
  ('pharmacy','ta','மருந்தகம்','முதல் தளத்தில், அறை ஆறுக்குச் செல்லுங்கள்.'),
  ('pharmacy','hi','फार्मेसी','कृपया पहली मंज़िल पर, कमरा छह में जाएँ।'),
  ('laboratory','en','Laboratory','Please go to the Second Floor, Room ten.'),
  ('laboratory','ta','ஆய்வகம்','இரண்டாம் தளத்தில், அறை பத்துக்குச் செல்லுங்கள்.'),
  ('laboratory','hi','प्रयोगशाला','कृपया दूसरी मंज़िल पर, कमरा दस में जाएँ।'),
  ('scan','en','Scan Centre','Please go to the Second Floor, Room eleven.'),
  ('scan','ta','ஸ்கேன் மையம்','இரண்டாம் தளத்தில், அறை பதினொன்றுக்குச் செல்லுங்கள்.'),
  ('scan','hi','स्कैन केंद्र','कृपया दूसरी मंज़िल पर, कमरा ग्यारह में जाएँ।');
