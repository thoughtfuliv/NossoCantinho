-- 1. Cria a tabela que guarda o estado compartilhado do casal
create table public.nosso_cantinho (
  id text primary key,
  dados jsonb not null default '{"names":{"a":"Lívia","b":"Evaldo"},"caixa":[],"goals":[],"plan":{"a":0,"b":0,"h":12}}'::jsonb,
  updated_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- 2. Insere o registro inicial do casal
insert into public.nosso_cantinho (id, dados)
values (
  'casal_principal',
  '{"names":{"a":"Lívia","b":"Evaldo"},"caixa":[],"goals":[],"plan":{"a":0,"b":0,"h":12}}'::jsonb
)
on conflict (id) do nothing;

-- 3. Ativa a segurança por linha (RLS)
alter table public.nosso_cantinho enable row level security;

-- 4. Permite que apenas usuários autenticados (você e o Evaldo) leiam e editem
create policy "Casal pode ler tudo"
on public.nosso_cantinho for select
to authenticated
using (true);

create policy "Casal pode editar tudo"
on public.nosso_cantinho for update
to authenticated
using (true)
with check (true);

-- 5. Habilita sincronização em tempo real (Realtime)
alter publication supabase_realtime add table public.nosso_cantinho;