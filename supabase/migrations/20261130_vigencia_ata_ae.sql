-- SIA-Saúde | Vigência da ATA/Contrato vinculada à AE
ALTER TABLE public.ae_solicitacoes
ADD COLUMN IF NOT EXISTS vigencia_ata DATE;
