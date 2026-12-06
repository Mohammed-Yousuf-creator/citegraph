-- +goose Up
CREATE TYPE workspace_role AS ENUM ('member', 'owner');

CREATE TABLE IF NOT EXISTS workspace_members (
    user_id      uuid NOT NULL REFERENCES users(user_id) ON DELETE RESTRICT,
    workspace_id uuid NOT NULL REFERENCES workspaces(workspace_id) ON DELETE RESTRICT,
    role         workspace_role NOT NULL,
    joined_at    timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (user_id, workspace_id)
);

-- +goose Down
DROP TABLE IF EXISTS workspace_members;
DROP TYPE IF EXISTS workspace_role;
