-- SIA-Saúde | Recebimento por item da AE
-- Execute no SQL Editor do Supabase antes de utilizar o registro de quantidades na AF.
alter table public.ae_itens
  add column if not exists quantidade_recebida numeric(14,3) not null default 0;

alter table public.ae_itens
  add column if not exists saldo_pendente numeric(14,3)
  generated always as (greatest(quantidade - quantidade_recebida, 0)) stored;

create index if not exists idx_afs_ae_id on public.afs(ae_id);
