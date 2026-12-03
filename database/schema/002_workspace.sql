-- +goose Up
CREATE TABLE IF NOT EXISTS public."Workspace"
(
    "WORKSPACE_ID" uuid NOT NULL,
    "Workspace_Name" text COLLATE pg_catalog."default" NOT NULL,
    "OwnerID" uuid NOT NULL,
    "Workspace_Description" text COLLATE pg_catalog."default",
    "Max_Members" numeric,
    "Created_At" timestamp with time zone NOT NULL,
    CONSTRAINT "Workspace_pkey" PRIMARY KEY ("WORKSPACE_ID"),
    CONSTRAINT "Owner_ID relates to USER_ID" FOREIGN KEY ("OwnerID")
        REFERENCES public."Users" ("User_ID") MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE CASCADE
);

ALTER TABLE IF EXISTS public."Workspace"
    OWNER to postgres;
-- +goose Down
DROP TABLE IF EXISTS public."Workspace";