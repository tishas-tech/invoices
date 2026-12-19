-- Invoice desk: run once in your Supabase project (SQL Editor → New query → Run).
create table if not exists public.inv_clients(
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null, data jsonb not null, updated_at timestamptz not null default now(),
  primary key (user_id, id));
create table if not exists public.inv_invoices(
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null, data jsonb not null, updated_at timestamptz not null default now(),
  primary key (user_id, id));
create table if not exists public.inv_settings(
  user_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data jsonb not null, updated_at timestamptz not null default now());

alter table public.inv_clients  enable row level security;
alter table public.inv_invoices enable row level security;
alter table public.inv_settings enable row level security;

-- Each signed-in person can only see and change their own rows.
create policy "own clients"  on public.inv_clients  for all to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "own invoices" on public.inv_invoices for all to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "own settings" on public.inv_settings for all to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
