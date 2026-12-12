-- Clinic website and patient records: database setup for Supabase.
-- Run this once in Supabase: SQL Editor > New query > paste > Run.

create table patients (
  id bigint generated always as identity primary key,
  name text not null,
  age int,
  gender text,
  phone text,
  address text,
  history text default '',
  created_at timestamptz default now()
);

create table prescriptions (
  id bigint generated always as identity primary key,
  patient_id bigint not null references patients(id) on delete cascade,
  medicines text not null,
  note text default '',
  created_at timestamptz default now()
);

create table patient_files (
  id bigint generated always as identity primary key,
  patient_id bigint not null references patients(id) on delete cascade,
  path text not null,
  name text not null,
  created_at timestamptz default now()
);

-- Public clinic details (name, timings, phone). One row only.
create table clinic_settings (
  id int primary key default 1 check (id = 1),
  data jsonb not null default '{}'
);

-- Row level security: patient data is readable only by a logged-in user.
alter table patients enable row level security;
alter table prescriptions enable row level security;
alter table patient_files enable row level security;
alter table clinic_settings enable row level security;

create policy "logged-in doctor only" on patients
  for all to authenticated using (true) with check (true);
create policy "logged-in doctor only" on prescriptions
  for all to authenticated using (true) with check (true);
create policy "logged-in doctor only" on patient_files
  for all to authenticated using (true) with check (true);

-- Clinic info is public to read, but only the doctor can change it.
create policy "anyone can read clinic info" on clinic_settings
  for select to anon, authenticated using (true);
create policy "doctor can add clinic info" on clinic_settings
  for insert to authenticated with check (true);
create policy "doctor can change clinic info" on clinic_settings
  for update to authenticated using (true) with check (true);

insert into clinic_settings (id, data) values (1, '{}');

-- Private storage for prescription photos and files.
insert into storage.buckets (id, name, public)
  values ('patient-files', 'patient-files', false);
create policy "doctor can upload files" on storage.objects
  for insert to authenticated with check (bucket_id = 'patient-files');
create policy "doctor can view files" on storage.objects
  for select to authenticated using (bucket_id = 'patient-files');
create policy "doctor can delete files" on storage.objects
  for delete to authenticated using (bucket_id = 'patient-files');
