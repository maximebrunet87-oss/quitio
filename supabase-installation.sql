-- À coller dans Supabase > SQL Editor > New query, puis « Run ».
-- Crée l'espace de stockage des données : chaque utilisateur ne peut lire et modifier que ses propres données.

create table if not exists public.etats (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.etats enable row level security;

create policy "lecture de ses données" on public.etats
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "création de ses données" on public.etats
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "modification de ses données" on public.etats
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "suppression de ses données" on public.etats
  for delete to authenticated using ((select auth.uid()) = user_id);

-- Permet à un utilisateur de supprimer son propre compte depuis l'application.
create or replace function public.supprimer_mon_compte()
returns void language sql security definer set search_path = public as $$
  delete from auth.users where id = (select auth.uid());
$$;
revoke all on function public.supprimer_mon_compte() from public, anon;
grant execute on function public.supprimer_mon_compte() to authenticated;
