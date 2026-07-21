-- ============================================================
-- FONTE DA VERDADE — Tabelas do GastoTech (V1 + V2)
-- ============================================================
-- Arquivo lido pelo agente @infra para entender a estrutura
-- do banco de dados. Toda alteracao no schema deve comecar aqui.
-- O backend (Node/Express) deve espelhar estes campos exatos.
-- ============================================================
-- MIGRATIONS:
--   migration.sql    → V1 (transacoes + calcular_saldo)
--   migration_v2.sql → V2 (contas, orcamentos, transferencias,
--                       conta_id em transacoes, calcular_saldo_por_conta)
-- ============================================================

-- ============================================================
-- V1: transacoes
-- ============================================================

CREATE TABLE transacoes (
  id          BIGSERIAL     PRIMARY KEY,
  user_id     UUID          NOT NULL REFERENCES auth.users(id),
  descricao   TEXT          NOT NULL,
  valor       DECIMAL(12,2) NOT NULL,
  tipo        TEXT          NOT NULL CHECK (tipo IN ('entrada', 'saida')),
  categoria   TEXT          NOT NULL,
  status      TEXT          NOT NULL DEFAULT 'ativa' CHECK (status IN ('ativa', 'cancelada')),
  data        TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
  created_at  TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
  updated_at  TIMESTAMPTZ   NOT NULL DEFAULT NOW()
);

ALTER TABLE transacoes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Usuario so ve suas proprias transacoes"
  ON transacoes FOR ALL
  USING (auth.uid() = user_id);

-- Funcao V1: saldo global do usuario
CREATE OR REPLACE FUNCTION calcular_saldo(p_user_id UUID)
RETURNS TABLE (saldo DECIMAL)
LANGUAGE plpgsql SECURITY DEFINER AS $$
BEGIN
  RETURN QUERY
  SELECT
    COALESCE(SUM(CASE WHEN tipo = 'entrada' THEN valor ELSE 0 END), 0) -
    COALESCE(SUM(CASE WHEN tipo = 'saida' AND status = 'ativa' THEN valor ELSE 0 END), 0)
  FROM transacoes
  WHERE user_id = p_user_id;
END;
$$;

-- ============================================================
-- V2: contas (carteiras)
-- ============================================================

CREATE TABLE contas (
  id            BIGSERIAL       PRIMARY KEY,
  user_id       UUID            NOT NULL REFERENCES auth.users(id),
  nome          TEXT            NOT NULL,
  tipo          TEXT            NOT NULL CHECK (tipo IN ('corrente', 'poupanca', 'dinheiro', 'investimento')),
  saldo_inicial DECIMAL(12,2)   NOT NULL DEFAULT 0,
  cor           TEXT            DEFAULT '#a78bfa',
  icone         TEXT            DEFAULT 'wallet',
  ativa         BOOLEAN         NOT NULL DEFAULT true,
  created_at    TIMESTAMPTZ     NOT NULL DEFAULT NOW(),
  updated_at    TIMESTAMPTZ     NOT NULL DEFAULT NOW()
);

ALTER TABLE contas ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Usuarios veem suas proprias contas"
  ON contas FOR ALL
  USING (auth.uid() = user_id);

-- Adiciona vinculo de transacao com conta
ALTER TABLE transacoes ADD COLUMN conta_id BIGINT REFERENCES contas(id);

-- ============================================================
-- V2: orcamentos mensais
-- ============================================================

CREATE TABLE orcamentos (
  id          BIGSERIAL       PRIMARY KEY,
  user_id     UUID            NOT NULL REFERENCES auth.users(id),
  categoria   TEXT            NOT NULL,
  mes         TEXT            NOT NULL CHECK (mes ~ '^\d{4}-\d{2}$'),
  limite      DECIMAL(12,2)   NOT NULL CHECK (limite > 0),
  created_at  TIMESTAMPTZ     NOT NULL DEFAULT NOW(),
  updated_at  TIMESTAMPTZ     NOT NULL DEFAULT NOW(),
  UNIQUE (user_id, categoria, mes)
);

ALTER TABLE orcamentos ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Usuarios veem seus proprios orcamentos"
  ON orcamentos FOR ALL
  USING (auth.uid() = user_id);

-- ============================================================
-- V2: transferencias entre contas
-- ============================================================

CREATE TABLE transferencias (
  id                BIGSERIAL       PRIMARY KEY,
  user_id           UUID            NOT NULL REFERENCES auth.users(id),
  conta_origem_id   BIGINT          NOT NULL REFERENCES contas(id),
  conta_destino_id  BIGINT          NOT NULL REFERENCES contas(id),
  valor             DECIMAL(12,2)   NOT NULL CHECK (valor > 0),
  descricao         TEXT,
  data              TIMESTAMPTZ     NOT NULL DEFAULT NOW(),
  created_at        TIMESTAMPTZ     NOT NULL DEFAULT NOW(),
  CONSTRAINT contas_diferentes CHECK (conta_origem_id <> conta_destino_id)
);

ALTER TABLE transferencias ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Usuarios veem suas proprias transferencias"
  ON transferencias FOR ALL
  USING (auth.uid() = user_id);

-- ============================================================
-- V2: funcao de saldo por conta
-- ============================================================

CREATE OR REPLACE FUNCTION calcular_saldo_por_conta(p_user_id UUID)
RETURNS TABLE (conta_id BIGINT, saldo DECIMAL)
LANGUAGE plpgsql SECURITY DEFINER AS $$
BEGIN
  RETURN QUERY
  SELECT
    c.id,
    c.saldo_inicial +
    COALESCE((SELECT SUM(CASE WHEN t.tipo = 'entrada' THEN t.valor ELSE -t.valor END)
              FROM transacoes t
              WHERE t.conta_id = c.id AND t.status = 'ativa'), 0) +
    COALESCE((SELECT SUM(t.valor) FROM transferencias t WHERE t.conta_destino_id = c.id), 0) -
    COALESCE((SELECT SUM(t.valor) FROM transferencias t WHERE t.conta_origem_id = c.id), 0)
    AS saldo
  FROM contas c
  WHERE c.user_id = p_user_id AND c.ativa = true;
END;
$$;

-- ============================================================
-- COMENTARIOS
-- ============================================================

COMMENT ON TABLE  transacoes        IS 'Transacoes financeiras do usuario (entradas e saidas)';
COMMENT ON TABLE  contas            IS 'Carteiras/contas bancarias do usuario (V2)';
COMMENT ON TABLE  orcamentos        IS 'Orcamentos mensais por categoria (V2)';
COMMENT ON TABLE  transferencias    IS 'Transferencias entre contas do mesmo usuario (V2)';
COMMENT ON COLUMN transacoes.conta_id IS 'FK para contas — vincula transacao a uma carteira (V2, nullable)';
