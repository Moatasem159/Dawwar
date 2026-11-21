CREATE TABLE dawwar_users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    phone_number      VARCHAR(20)  NOT NULL,
    country_code      VARCHAR(5)   NOT NULL,
    display_name      VARCHAR(100),
    email             VARCHAR(255),
    role_id BIGINT NOT NULL,
    phone_verified_at TIMESTAMPTZ  NOT NULL,
    email_verified_at TIMESTAMPTZ,

    created_at        TIMESTAMPTZ  NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at        TIMESTAMPTZ  NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_dawwar_users_role FOREIGN KEY (role_id) REFERENCES roles(id),
    CONSTRAINT uq_dawwar_users_phone_number
        UNIQUE (phone_number),
    CONSTRAINT chk_dawwar_users_display_name
        CHECK (
            display_name IS NULL
            OR length(trim(display_name)) > 0
        )
);

CREATE UNIQUE INDEX uq_dawwar_users_email
    ON dawwar_users (LOWER(email))
    WHERE email IS NOT NULL;