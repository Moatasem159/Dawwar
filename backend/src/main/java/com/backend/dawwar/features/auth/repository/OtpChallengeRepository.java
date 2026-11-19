package com.backend.dawwar.features.auth.repository;

import com.backend.dawwar.features.auth.entity.OtpChallenge;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;
import java.util.UUID;

public interface OtpChallengeRepository
        extends JpaRepository<OtpChallenge, UUID> {

    Optional<OtpChallenge> findTopByPhoneNumberOrderByCreatedAtDesc(
            String phoneNumber
    );
}
