-- Khidmat-e-Rasool Committee: Supabase schema + initial Chatti Sharif 2026 data
create extension if not exists pgcrypto;

create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);
create or replace function public.is_committee_admin()
returns boolean language sql stable security definer set search_path = public
as $$ select exists (select 1 from public.admin_users where user_id = auth.uid()); $$;
revoke all on function public.is_committee_admin() from public;
grant execute on function public.is_committee_admin() to authenticated;

create table if not exists public.members (
  id text primary key,
  name text not null,
  created_at timestamptz not null default now()
);
create table if not exists public.events (
  id text primary key,
  name text not null,
  event_date date not null,
  created_at timestamptz not null default now()
);
create table if not exists public.contributions (
  id text primary key,
  event_id text not null references public.events(id) on delete cascade,
  member_id text references public.members(id) on delete set null,
  contributor_name text,
  amount numeric(12,2) not null check (amount > 0),
  entry_date date not null,
  note text not null default ''
);
create table if not exists public.expenses (
  id text primary key,
  event_id text not null references public.events(id) on delete cascade,
  description text not null,
  amount numeric(12,2) not null check (amount > 0),
  entry_date date not null
);

alter table public.admin_users enable row level security;
alter table public.members enable row level security;
alter table public.events enable row level security;
alter table public.contributions enable row level security;
alter table public.expenses enable row level security;

drop policy if exists "Admins can view own admin row" on public.admin_users;
create policy "Admins can view own admin row" on public.admin_users for select to authenticated using (user_id = auth.uid());
drop policy if exists "Public can read members" on public.members;
create policy "Public can read members" on public.members for select to anon, authenticated using (true);
drop policy if exists "Admins manage members" on public.members;
create policy "Admins manage members" on public.members for all to authenticated using (public.is_committee_admin()) with check (public.is_committee_admin());
drop policy if exists "Public can read events" on public.events;
create policy "Public can read events" on public.events for select to anon, authenticated using (true);
drop policy if exists "Admins manage events" on public.events;
create policy "Admins manage events" on public.events for all to authenticated using (public.is_committee_admin()) with check (public.is_committee_admin());
drop policy if exists "Public can read contributions" on public.contributions;
create policy "Public can read contributions" on public.contributions for select to anon, authenticated using (true);
drop policy if exists "Admins manage contributions" on public.contributions;
create policy "Admins manage contributions" on public.contributions for all to authenticated using (public.is_committee_admin()) with check (public.is_committee_admin());
drop policy if exists "Public can read expenses" on public.expenses;
create policy "Public can read expenses" on public.expenses for select to anon, authenticated using (true);
drop policy if exists "Admins manage expenses" on public.expenses;
create policy "Admins manage expenses" on public.expenses for all to authenticated using (public.is_committee_admin()) with check (public.is_committee_admin());

-- Initial public accounting data. Phone numbers are intentionally not imported.

insert into public.members (id,name) values ('ih4eofq','SANNAN SHAIKH') on conflict (id) do update set name=excluded.name;
insert into public.members (id,name) values ('jx15rhd','ASLAM PATHAN') on conflict (id) do update set name=excluded.name;
insert into public.members (id,name) values ('sjg1upd','ARSHAN SHAIKH') on conflict (id) do update set name=excluded.name;
insert into public.members (id,name) values ('l4wni9a','IZHAR PATEL') on conflict (id) do update set name=excluded.name;
insert into public.members (id,name) values ('tp16npe','NAWAZ SHAIKH') on conflict (id) do update set name=excluded.name;
insert into public.members (id,name) values ('mslw18l','INUS SHAIKH') on conflict (id) do update set name=excluded.name;
insert into public.members (id,name) values ('xhg3m8i','ALTMAS KHATIK') on conflict (id) do update set name=excluded.name;
insert into public.members (id,name) values ('w19cwxu','EBAD SHAIKH') on conflict (id) do update set name=excluded.name;
insert into public.members (id,name) values ('v5u3axm','NEHAL KHATIK') on conflict (id) do update set name=excluded.name;
insert into public.members (id,name) values ('w9tk08e','TAUFIK KHATIK') on conflict (id) do update set name=excluded.name;
insert into public.members (id,name) values ('kst561g','ZAID SHAIKH') on conflict (id) do update set name=excluded.name;
insert into public.members (id,name) values ('vyqdxkq','HAFIZ SHAIKH') on conflict (id) do update set name=excluded.name;
insert into public.members (id,name) values ('8uwninv','HUZAIFAH SHAIKH') on conflict (id) do update set name=excluded.name;
insert into public.members (id,name) values ('ogrh4x4','SAJID KHAN') on conflict (id) do update set name=excluded.name;
insert into public.members (id,name) values ('yfgv1sj','AHAD SHAIKH') on conflict (id) do update set name=excluded.name;
insert into public.members (id,name) values ('vr4dtoi','AYAN TAMBOLI') on conflict (id) do update set name=excluded.name;
insert into public.members (id,name) values ('l2v5067','MINHAZ') on conflict (id) do update set name=excluded.name;
insert into public.members (id,name) values ('mmbe5r7','ANJAL PATHAN') on conflict (id) do update set name=excluded.name;
insert into public.events (id,name,event_date) values ('82n76tg','Chatti Sharif 2026','2026-12-16') on conflict (id) do update set name=excluded.name,event_date=excluded.event_date;
insert into public.contributions (id,event_id,member_id,contributor_name,amount,entry_date,note) values ('m96jywc','82n76tg','ih4eofq',null,200,'2026-12-16','') on conflict (id) do nothing;
insert into public.contributions (id,event_id,member_id,contributor_name,amount,entry_date,note) values ('04dxfd3','82n76tg','jx15rhd',null,200,'2026-12-16','') on conflict (id) do nothing;
insert into public.contributions (id,event_id,member_id,contributor_name,amount,entry_date,note) values ('3cnzwls','82n76tg','sjg1upd',null,200,'2026-12-16','') on conflict (id) do nothing;
insert into public.contributions (id,event_id,member_id,contributor_name,amount,entry_date,note) values ('w8tv2z2','82n76tg','tp16npe',null,200,'2026-12-16','') on conflict (id) do nothing;
insert into public.contributions (id,event_id,member_id,contributor_name,amount,entry_date,note) values ('fc83i52','82n76tg','mslw18l',null,200,'2026-12-16','') on conflict (id) do nothing;
insert into public.contributions (id,event_id,member_id,contributor_name,amount,entry_date,note) values ('7du8d5g','82n76tg','xhg3m8i',null,200,'2026-12-16','') on conflict (id) do nothing;
insert into public.contributions (id,event_id,member_id,contributor_name,amount,entry_date,note) values ('9proxgp','82n76tg','w19cwxu',null,200,'2026-12-16','') on conflict (id) do nothing;
insert into public.contributions (id,event_id,member_id,contributor_name,amount,entry_date,note) values ('745qhzz','82n76tg','v5u3axm',null,200,'2026-12-16','') on conflict (id) do nothing;
insert into public.contributions (id,event_id,member_id,contributor_name,amount,entry_date,note) values ('asv7wsm','82n76tg','w9tk08e',null,200,'2026-12-16','') on conflict (id) do nothing;
insert into public.contributions (id,event_id,member_id,contributor_name,amount,entry_date,note) values ('s90rdvn','82n76tg','kst561g',null,200,'2026-12-16','') on conflict (id) do nothing;
insert into public.contributions (id,event_id,member_id,contributor_name,amount,entry_date,note) values ('fsyashh','82n76tg','8uwninv',null,200,'2026-12-16','') on conflict (id) do nothing;
insert into public.contributions (id,event_id,member_id,contributor_name,amount,entry_date,note) values ('d5wv58v','82n76tg','l2v5067',null,200,'2026-12-16','') on conflict (id) do nothing;
insert into public.contributions (id,event_id,member_id,contributor_name,amount,entry_date,note) values ('8l9c0i9','82n76tg',null,'ZAID RELATIVE',200,'2026-12-16','') on conflict (id) do nothing;
insert into public.contributions (id,event_id,member_id,contributor_name,amount,entry_date,note) values ('ti576bs','82n76tg',null,'SANNAN KE GHARWALE',200,'2026-12-16','') on conflict (id) do nothing;
insert into public.contributions (id,event_id,member_id,contributor_name,amount,entry_date,note) values ('ygcynna','82n76tg','mmbe5r7',null,200,'2026-12-18','') on conflict (id) do nothing;
insert into public.expenses (id,event_id,description,amount,entry_date) values ('624un63','82n76tg','MILK, MILKMATE, SUGAR',1292,'2026-12-16') on conflict (id) do nothing;
insert into public.expenses (id,event_id,description,amount,entry_date) values ('hn01458','82n76tg','DABBA',400,'2026-12-16') on conflict (id) do nothing;
insert into public.expenses (id,event_id,description,amount,entry_date) values ('eu2y6tq','82n76tg','MAWA',190,'2026-12-16') on conflict (id) do nothing;
insert into public.expenses (id,event_id,description,amount,entry_date) values ('h19trt0','82n76tg','DRYFRUIT',970,'2026-12-16') on conflict (id) do nothing;