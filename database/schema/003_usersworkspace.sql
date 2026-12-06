-- +goose Up
CREATE TYPE role AS ENUM ('Member', 'Owner');
CREATE TABLE IF NOT EXISTS public."Workspace_Member"
(
    "User_ID" uuid NOT NULL REFERENCES public."Users",
    "Workspace_ID" uuid NOT NULL REFERENCES public."Workspace",
    "Role" role NOT NULL,
    "Joined_At" timestamp with time zone NOT NULL,
    CONSTRAINT "Primarykey" PRIMARY KEY ("User_ID", "Workspace_ID")
);
ALTER TABLE IF EXISTS public."Workspace_Member"
    OWNER to postgres;
-- +goose Down
DROP TABLE IF EXISTS public."Workspace_Member";