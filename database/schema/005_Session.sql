-- +goose Up
CREATE TABLE IF NOT EXISTS Session (
    session_id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    created_at timestamptz NOT NULL DEFAULT now(),
    expires_at timestamptz NOT NULL,
    user_id uuid NOT NULL REFERENCES users(user_id) ON DELETE RESTRICT,
    revoked_at timestamptz
);
-- +goose Down
DROP TABLE IF EXISTS Session;