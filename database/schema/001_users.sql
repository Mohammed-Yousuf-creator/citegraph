-- +goose Up
CREATE TABLE IF NOT EXISTS users (
    user_id           uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    username          text NOT NULL UNIQUE,
    created_at        timestamptz NOT NULL DEFAULT now(),
    updated_at        timestamptz NOT NULL DEFAULT now(),
    bio               text,
    avatar_url        text,
    email             text NOT NULL UNIQUE,
    email_verified_at timestamptz,
    password_hash     text NOT NULL
);

-- +goose Down
DROP TABLE IF EXISTS public."Users";