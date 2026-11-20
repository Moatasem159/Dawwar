package com.backend.dawwar.features.auth.service.impl;

import com.backend.dawwar.core.security.jwt.JwtService;
import com.backend.dawwar.features.auth.dto.response.TokenResponseDto;
import com.backend.dawwar.features.auth.entity.RefreshToken;
import com.backend.dawwar.features.auth.repository.RefreshTokenRepository;
import com.backend.dawwar.features.auth.service.token.IRefreshTokenService;
import com.backend.dawwar.features.user.entity.DawwarUser;
import com.backend.dawwar.features.user.repository.DawwarUserRepository;
import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.Base64;
import java.util.HexFormat;
import java.util.UUID;


@Service
@RequiredArgsConstructor
public class RefreshTokenServiceImpl implements IRefreshTokenService {

    private static final SecureRandom SECURE_RANDOM = new SecureRandom();
    private static final int REFRESH_TOKEN_BYTES = 32;

    private final RefreshTokenRepository refreshTokenRepository;
    private final DawwarUserRepository userRepository;
    private final JwtService jwtService;

    @Value("${security.jwt.refresh-token-expiration}")
    private long refreshTokenExpiration;

    // Issue the initial token pair after successful OTP verification.
    @Transactional
    @Override
    public TokenResponseDto issueTokens(UUID userId) {

        String refreshToken = generateRefreshToken();

        saveRefreshToken(userId, refreshToken);

        String accessToken = jwtService.generateAccessToken(userId);
        return new TokenResponseDto(
                accessToken,
                refreshToken,
                jwtService.getAccessTokenExpirationSeconds()
        );
    }

    // Rotate the refresh token and issue a new access token.
    @Transactional
    @Override
    public TokenResponseDto refresh(String rawRefreshToken) {

        String tokenHash = hashToken(rawRefreshToken);

        RefreshToken oldToken = refreshTokenRepository
                .findByTokenHashForUpdate(tokenHash)
                .orElseThrow(this::invalidRefreshToken);

        if (!oldToken.isActive()) {
            throw invalidRefreshToken();
        }

        // Get the user through the JPA relationship.
        DawwarUser user = oldToken.getUser();
        UUID userId = user.getId();

        // Revoke the old token before issuing a replacement.
        oldToken.revoke();

        String newRefreshToken = generateRefreshToken();

        saveRefreshToken(userId, newRefreshToken);

        String newAccessToken = jwtService.generateAccessToken(userId);

        return new TokenResponseDto(
                newAccessToken,
                newRefreshToken,
                jwtService.getAccessTokenExpirationSeconds()
        );
    }

    // Revoke a refresh token during logout.
    @Transactional
    @Override
    public void revoke(String rawRefreshToken) {

        String tokenHash = hashToken(rawRefreshToken);

        refreshTokenRepository
                .findByTokenHashForUpdate(tokenHash)
                .ifPresent(token -> {
                    if (token.isActive()) {
                        token.revoke();
                    }
                });
    }

    private void saveRefreshToken(UUID userId, String rawToken) {

        DawwarUser user = userRepository.findById(userId)
                .orElseThrow(() ->
                        new EntityNotFoundException("User not found"));

        Instant expiresAt = Instant.now()
                .plus(refreshTokenExpiration, ChronoUnit.MILLIS);

        RefreshToken refreshToken = new RefreshToken();

        refreshToken.setUser(user);
        refreshToken.setTokenHash(rawToken);
        refreshToken.setExpiresAt(expiresAt);

        refreshTokenRepository.save(refreshToken);
    }

    private String generateRefreshToken() {

        byte[] randomBytes = new byte[REFRESH_TOKEN_BYTES];

        SECURE_RANDOM.nextBytes(randomBytes);

        return Base64.getUrlEncoder()
                .withoutPadding()
                .encodeToString(randomBytes);
    }

    private String hashToken(String token) {

        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");

            byte[] hash = digest.digest(
                    token.getBytes(StandardCharsets.UTF_8)
            );

            return HexFormat.of().formatHex(hash);

        } catch (NoSuchAlgorithmException exception) {
            throw new IllegalStateException(
                    "SHA-256 algorithm is not available",
                    exception
            );
        }
    }

    private ResponseStatusException invalidRefreshToken() {
        return new ResponseStatusException(
                HttpStatus.UNAUTHORIZED,
                "auth.refresh-token.invalid"
        );
    }
}
