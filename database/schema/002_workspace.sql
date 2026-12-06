-- +goose Up
CREATE TABLE IF NOT EXISTS workspaces (
    workspace_id          uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_name        text NOT NULL,
    owner_id              uuid NOT NULL REFERENCES users(user_id) ON DELETE RESTRICT,
    workspace_description text,
    max_members           integer,
    created_at            timestamptz NOT NULL DEFAULT now()
);

-- +goose Down
DROP TABLE IF EXISTS workspaces;
