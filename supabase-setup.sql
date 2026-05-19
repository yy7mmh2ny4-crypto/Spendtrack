-- Run this in your Supabase SQL Editor (Step 3 of the setup guide)
-- It creates the two tables the app needs.

create table cards (
  id uuid default gen_random_uuid() primary key,
  created_at timestamptz default now(),
  name text not null,
  last4 text,
  type text,
  color text default '#6366f1',
  target numeric default 0
);

create table transactions (
  id uuid default gen_random_uuid() primary key,
  created_at timestamptz default now(),
  date date not null,
  description text not null,
  category text,
  card_id uuid references cards(id) on delete set null,
  amount numeric not null,
  notes text default ''
);

-- Allow public read/write (fine for a private family app)
alter table cards enable row level security;
alter table transactions enable row level security;

create policy "Allow all" on cards for all using (true) with check (true);
create policy "Allow all" on transactions for all using (true) with check (true);
