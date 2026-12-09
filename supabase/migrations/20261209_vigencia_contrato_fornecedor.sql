-- Vigência centralizada no cadastro do fornecedor.
-- AEs e AFs continuam guardando a data aplicada no momento do cadastro.
ALTER TABLE public.fornecedores
ADD COLUMN IF NOT EXISTS vigencia_contrato DATE;

COMMENT ON COLUMN public.fornecedores.vigencia_contrato IS
'Data final de vigência da ATA/Contrato vinculada ao fornecedor.';
