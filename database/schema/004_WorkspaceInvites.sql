-- +goose Up
CREATE TABLE IF NOT EXISTS workspace_invites (
    invite_id    uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id uuid NOT NULL REFERENCES workspaces(workspace_id) ON DELETE RESTRICT,
    token_hash   bytea NOT NULL UNIQUE,
    created_by   uuid NOT NULL REFERENCES users(user_id) ON DELETE RESTRICT,
    created_at   timestamptz NOT NULL DEFAULT now(),
    expires_at   timestamptz NOT NULL,
    revoked_at   timestamptz
);

-- +goose Down
DROP TABLE IF EXISTS workspace_invites;
