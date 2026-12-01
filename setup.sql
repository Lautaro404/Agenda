-- Pegar todo esto en Supabase: SQL Editor > New query > Run
-- Cada usuario tiene su propia agenda: solo ve y modifica sus turnos.

create table if not exists public.turnos (
  id text primary key,
  date text not null,
  hour int not null,
  who text not null,
  what text default '',
  rec boolean not null default false,
  user_id uuid default auth.uid(),
  updated_at timestamptz default now()
);

-- Si la tabla ya existia de antes, agrega el dueño
alter table public.turnos add column if not exists user_id uuid default auth.uid();

alter table public.turnos enable row level security;

drop policy if exists "usuarios autenticados" on public.turnos;
drop policy if exists "cada usuario ve lo suyo" on public.turnos;

create policy "cada usuario ve lo suyo" on public.turnos
  for all to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid());

-- Actualizacion en tiempo real entre celu y compu
alter publication supabase_realtime add table public.turnos;
