package com.backend.dawwar.features.user.repository;

import com.backend.dawwar.features.user.entity.DawwarUser;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;
import java.util.UUID;

public interface DawwarUserRepository extends JpaRepository<DawwarUser, UUID> {
    Optional<DawwarUser> findByCountryCodeAndPhoneNumber(String countryCode, String phoneNumber);
    boolean existsByCountryCodeAndPhoneNumber(String countryCode, String phoneNumber);
}
