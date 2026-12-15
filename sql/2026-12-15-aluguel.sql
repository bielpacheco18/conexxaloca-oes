-- Situação de aluguel do motorista (marcada pelo admin no painel)
alter table public.cadastros
  add column if not exists aluguel text check (aluguel in ('procurando','ja_alugou'));

-- O formulário público nunca define a situação de aluguel
drop policy if exists "form_insere" on public.cadastros;
create policy "form_insere" on public.cadastros
  for insert to anon
  with check (status = 'novo' and notas is null and aluguel is null);
