-- The profile page shows "bound as <nickname>" for provider identities.
-- The nickname is provider data (DingTalk Nick), not a local user field, so
-- it lives on the binding row and is written when the binding is created.
-- Idempotent: deployments that previously ran this content under an older
-- migration numbering already have the column; re-running must be a no-op.
ALTER TABLE user_identities ADD COLUMN IF NOT EXISTS display_name VARCHAR(191) NOT NULL DEFAULT '';
