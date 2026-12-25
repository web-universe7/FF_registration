-- 1. Create the registrations table
create table ff_registrations (
  id uuid default gen_random_uuid() primary key,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null,
  team_name text not null,
  leader_name text not null,
  mobile_number text not null,
  player1_ff_name text not null,
  player2_ff_name text not null,
  player3_ff_name text not null,
  player4_ff_name text not null,
  payment_done boolean not null,
  screenshot_url text,
  terms_accepted boolean not null,
  status text default 'pending' check (status in ('pending', 'confirmed', 'declined'))
);

-- 2. Enable Row Level Security (RLS)
alter table ff_registrations enable row level security;

-- 3. Anyone can submit a registration (INSERT)
create policy "Public can register" on ff_registrations
  for insert to anon with check (true);

-- 4. Anyone can check status (SELECT)
create policy "Public can view status" on ff_registrations
  for select to anon, authenticated using (true);

-- 5. ONLY logged-in Admin can Approve/Reject (UPDATE)
create policy "Admin can update status" on ff_registrations
  for update to authenticated using (true);

-- Grant API roles table privileges; RLS policies still restrict row access
grant select, insert on public.ff_registrations to anon;
grant select, update on public.ff_registrations to authenticated;

-- 6. Enable Realtime for instant player notifications
alter publication supabase_realtime add table ff_registrations;

-- 7. Create and configure the payment proof storage bucket
insert into storage.buckets (id, name, public)
values ('payment-proofs', 'payment-proofs', true)
on conflict (id) do update set public = true;

create policy "Public can upload payment proofs"
on storage.objects for insert
to anon
with check (bucket_id = 'payment-proofs');

create policy "Payment proofs are publicly readable"
on storage.objects for select
to anon, authenticated
using (bucket_id = 'payment-proofs');
