CREATE TABLE dawwar_users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    phone_number    VARCHAR(20)  NOT NULL,

    country_code    VARCHAR(5)   NOT NULL,

    display_name VARCHAR(100),

    email VARCHAR(255),

    phone_verified_at TIMESTAMPTZ NOT NULL,

    email_verified_at TIMESTAMPTZ,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_users_phone_number
        UNIQUE (phone_number),

    CONSTRAINT chk_users_display_name
        CHECK (
            display_name IS NULL
            OR length(trim(display_name)) > 0
        )
);
CREATE UNIQUE INDEX uq_users_email
ON users (LOWER(email))
WHERE email IS NOT NULL;
