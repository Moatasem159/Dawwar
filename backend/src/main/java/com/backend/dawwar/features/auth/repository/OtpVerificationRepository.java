package com.backend.dawwar.features.auth.repository;

import com.backend.dawwar.features.auth.entity.OtpVerification;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.Optional;

public interface OtpVerificationRepository
        extends JpaRepository<OtpVerification, Long> {

    Optional<OtpVerification> findFirstByCountryCodeAndPhoneNumberOrderByCreatedAtDesc(
            String countryCode, String phoneNumber
    );

    int countByCountryCodeAndPhoneNumberAndCreatedAtAfter(
            String countryCode, String phoneNumber, Instant after);

    /**
     * Takes one of the code's attempts, if any are left: the check and the increment are a single
     * statement, so simultaneous guesses can't all pass the check before any is counted.
     *
     * @return 1 if an attempt was taken, 0 if the code has none left
     */
    @Modifying
    @Transactional
    @Query("""
            UPDATE OtpVerification o SET o.attemptCount = o.attemptCount + 1, o.updatedAt = :now
            WHERE o.id = :id AND o.attemptCount < :maxAttempts
            """)
    int takeAttempt(Long id, int maxAttempts, Instant now);

    /**
     * Fills in a reserved row once its code has been issued.
     */
    @Modifying
    @Transactional
    @Query("UPDATE OtpVerification o SET o.otpHash = :otpHash, o.expiresAt = :expiresAt, o.updatedAt = :now "
            + "WHERE o.id = :id")
    void activate(Long id, String otpHash, Instant expiresAt, Instant now);

    // Targeted updates (rather than saving the whole entity) so a stale copy can't overwrite attempt_count.
    @Modifying
    @Transactional
    @Query("UPDATE OtpVerification o SET o.verifiedAt = :now, o.consumedAt=:now, o.updatedAt = :now WHERE o.id = :id")
    void markAsUsed(Long id, Instant now);
}
