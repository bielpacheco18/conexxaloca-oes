-- Novos campos (30/11): e-mail, garagem, modelo, caução e prints do app
alter table public.cadastros
  add column if not exists email text check (email ~ '^[^\s@]+@[^\s@]+\.[^\s@]{2,}$'),
  add column if not exists garagem text check (garagem in ('Sim','Não')),
  add column if not exists modelo_interesse text check (char_length(modelo_interesse) <= 80),
  add column if not exists caucao_aluguel text check (caucao_aluguel in ('Sim','Não')),
  add column if not exists prints_paths text[] not null default '{}';
