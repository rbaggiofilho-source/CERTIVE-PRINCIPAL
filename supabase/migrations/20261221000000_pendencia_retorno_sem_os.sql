-- Novo tipo de pendência do fechamento: retorno (reapresentação) feito e
-- registrado no relatório do DETRAN, mas sem OS de retorno no sistema.
alter table public.pendencias_fechamento drop constraint if exists pendencias_fechamento_tipo_check;
alter table public.pendencias_fechamento add constraint pendencias_fechamento_tipo_check
  check (tipo = any (array['laudo_sem_os','retorno_sem_os','os_sem_laudo','placa_errada','valor_divergente','os_aberta']::text[]));
