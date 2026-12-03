-- +goose Up
CREATE TABLE IF NOT EXISTS public."Users"
(
    "User_ID" uuid NOT NULL,
    "Username" "char"[] NOT NULL,
    "Created_At" timestamp with time zone NOT NULL,
    "Updated_At" timestamp with time zone NOT NULL,
    "Bio" "char"[],
    "Avatar_URL" "char"[],
    "Email" "char"[] NOT NULL,
    "Email_Verified_At" timestamp with time zone NOT NULL,
    "Password_Hash" "char"[] NOT NULL,
    CONSTRAINT "Users_pkey" PRIMARY KEY ("User_ID")
);

-- +goose Down
DROP TABLE IF EXISTS public."Users";