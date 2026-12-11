-- Origem do cadastro (UTMs do anúncio)
alter table public.cadastros
  add column if not exists utm_source   text check (char_length(utm_source)   <= 300),
  add column if not exists utm_medium   text check (char_length(utm_medium)   <= 300),
  add column if not exists utm_campaign text check (char_length(utm_campaign) <= 300),
  add column if not exists utm_term     text check (char_length(utm_term)     <= 300),
  add column if not exists utm_content  text check (char_length(utm_content)  <= 300),
  add column if not exists ref          text check (char_length(ref)          <= 300),
  add column if not exists fbclid       text check (char_length(fbclid)       <= 300);
