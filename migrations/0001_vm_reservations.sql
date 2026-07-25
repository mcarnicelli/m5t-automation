CREATE TABLE IF NOT EXISTS vm_reservations (
    workflow_id  TEXT PRIMARY KEY,
    vmid         INTEGER NOT NULL UNIQUE,
    tag          TEXT NOT NULL,
    status       TEXT NOT NULL DEFAULT 'reserved',
    created_at   TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_vm_reservations_status ON vm_reservations (status);
