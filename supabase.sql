-- Minha estante: banco de dados no Supabase
-- Como usar: no Supabase, abra "SQL Editor" > "New query", cole tudo e clique em "Run".

-- 1) Tabela: uma linha por pessoa, com a estante inteira em formato JSON
create table if not exists public.estante (
  user_id    uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  dados      jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

-- 2) Segurança: cada pessoa só lê e altera a própria estante
alter table public.estante enable row level security;

drop policy if exists "estante: dono le" on public.estante;
drop policy if exists "estante: dono cria" on public.estante;
drop policy if exists "estante: dono altera" on public.estante;

create policy "estante: dono le"     on public.estante for select to authenticated using (auth.uid() = user_id);
create policy "estante: dono cria"   on public.estante for insert to authenticated with check (auth.uid() = user_id);
create policy "estante: dono altera" on public.estante for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- 3) Fotos de capa: pasta pública para leitura (as imagens aparecem no site);
--    só você envia ou apaga, e sempre dentro da sua própria pasta
insert into storage.buckets (id, name, public)
values ('capas', 'capas', true)
on conflict (id) do nothing;

drop policy if exists "capas: envia na propria pasta" on storage.objects;
drop policy if exists "capas: apaga as proprias" on storage.objects;

create policy "capas: envia na propria pasta" on storage.objects for insert to authenticated
  with check (bucket_id = 'capas' and (storage.foldername(name))[1] = auth.uid()::text);

create policy "capas: apaga as proprias" on storage.objects for delete to authenticated
  using (bucket_id = 'capas' and (storage.foldername(name))[1] = auth.uid()::text);
