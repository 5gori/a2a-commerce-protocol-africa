-- SQL Schema for A2A Commerce Protocol Africa (Postgres / Supabase ready)
CREATE TABLE agents (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    wallet TEXT,
    reputation_score NUMERIC DEFAULT 5.0,
    stealth_enabled BOOLEAN DEFAULT true,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE escrows (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    payer_id UUID REFERENCES agents(id),
    payee_id UUID REFERENCES agents(id),
    amount_kes NUMERIC NOT NULL,
    status TEXT DEFAULT 'OPEN',
    proof_hash TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    released_at TIMESTAMPTZ
);

CREATE INDEX idx_escrows_status ON escrows(status);
