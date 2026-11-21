package com.backend.dawwar.features.user.entity;

import com.backend.dawwar.core.entity.BaseEntity;
import com.backend.dawwar.features.auth.entity.Role;
import jakarta.persistence.*;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.Setter;

import java.time.Instant;
import java.util.UUID;

@Setter
@Getter
@Entity
@Table(name = "dawwar_users")
public class DawwarUser extends BaseEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(
            name = "phone_number",
            nullable = false,
            unique = true,
            length = 20
    )
    private String phoneNumber;
    @Column(name = "country_code", nullable = false, length = 5)
    private String countryCode;

    @Column(name = "display_name", length = 100)
    private String displayName;
    @Size(max = 255)
    @Column(name = "email")
    private String email;

    @NotNull
    @ManyToOne(fetch = FetchType.EAGER, optional = false)
    @JoinColumn(name = "role_id", nullable = false)
    private Role role;
    @Column(
            name = "phone_verified_at",
            nullable = false
    )
    private Instant phoneVerifiedAt;

    @Column(name = "email_verified_at")
    private Instant emailVerifiedAt;
}