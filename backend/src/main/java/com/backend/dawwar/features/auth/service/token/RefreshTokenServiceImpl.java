package com.backend.dawwar.features.auth.service.token;

import com.backend.dawwar.core.security.jwt.JwtService;
import com.backend.dawwar.features.auth.dto.response.TokenResponseDto;
import com.backend.dawwar.features.auth.entity.RefreshToken;
import com.backend.dawwar.features.auth.exception.InvalidRefreshTokenException;
import com.backend.dawwar.features.auth.repository.RefreshTokenRepository;
import com.backend.dawwar.features.user.entity.DawwarUser;
import com.backend.dawwar.features.user.repository.DawwarUserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.time.Instant;
import java.util.Base64;
import java.util.HexFormat;
import java.util.UUID;


@Service
@RequiredArgsConstructor
public class RefreshTokenServiceImpl implements IRefreshTokenService {
    private static final SecureRandom SECURE_RANDOM = new SecureRandom();
    private static final int REFRESH_TOKEN_BYTES = 32;
    private final RefreshTokenRepository refreshTokenRepository;
    private final DawwarUserRepository dawwarUserRepository;
    private final JwtService jwtService;
    private final TokenProperties tokenProperties;

    // Issue the initial token pair after successful OTP verification.
    @Transactional
    @Override
    public TokenResponseDto generateAuthTokens(DawwarUser userId, String familyId) {
        String refreshToken = generateRefreshToken();
        String accessToken = jwtService.generateAccessToken(userId);
        saveRefreshToken(refreshToken, userId.getId(), familyId);
        return new TokenResponseDto(
                accessToken,
                tokenProperties.accessTokenExpiry().toSeconds(),
                refreshToken,
                tokenProperties.refreshTokenExpiry().toSeconds());
    }

    // Rotate the refresh token and issue a new access token.
    @Transactional(noRollbackFor = InvalidRefreshTokenException.class)
    @Override
    public TokenResponseDto refresh(String rawRefreshToken) {
        Instant now = Instant.now();
        String tokenHash = hashToken(rawRefreshToken);
        RefreshToken current = refreshTokenRepository.findByTokenHashForUpdate(tokenHash).orElseThrow(() -> new InvalidRefreshTokenException("refresh-token.invalid"));
        if (current.isRevoked()) {
            refreshTokenRepository.revokeFamily(current.getFamilyId(), now);
            throw new InvalidRefreshTokenException("refresh-token.invalid");
        }
        if (current.isExpired(now)) {
            throw new InvalidRefreshTokenException("refresh-token.invalid");
        }
        DawwarUser user = dawwarUserRepository.findById(current.getUserId()).orElseThrow();
        current.setRevokedAt(now);
        return generateAuthTokens(user, current.getFamilyId());
    }

    // Revoke a refresh token during logout.
    @Transactional
    @Override
    public void revoke(String rawRefreshToken) {
        String tokenHash = hashToken(rawRefreshToken);
        refreshTokenRepository.findByTokenHashForUpdate(tokenHash)
                .ifPresent(token -> refreshTokenRepository.revokeFamily(token.getFamilyId(), Instant.now()));
    }

    private void saveRefreshToken(String token, UUID userId, String familyId) {
        refreshTokenRepository.save(RefreshToken.builder()
                .userId(userId)
                .familyId(familyId)
                .tokenHash(hashToken(token))
                .createdAt(Instant.now())
                .expiresAt(Instant.now().plus(tokenProperties.refreshTokenExpiry()))
                .build());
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
}
