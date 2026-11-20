package com.backend.dawwar.core.security.jwt;

import com.backend.dawwar.features.auth.service.token.TokenProperties;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.JwtException;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
import java.util.Date;
import java.util.UUID;

@Component
@RequiredArgsConstructor
public class JwtService {
    private final SecretKey secretKey;
    private final TokenProperties tokenProperties;
    // Generate a JWT access token for a user.
    public String generateAccessToken(UUID userId) {
        Date now = new Date();
        Date expiration = new Date(now.getTime() + tokenProperties.accessTokenExpiry().toMillis());
        return Jwts.builder()
                .subject(userId.toString())
                .issuedAt(now)
                .expiration(expiration)
                .signWith(secretKey)
                .compact();
    }

    // Extract the user ID from a valid token.
    public UUID extractUserId(String token) {

        Claims claims = extractClaims(token);

        return UUID.fromString(claims.getSubject());
    }

    // Validate the token and ensure it belongs to the expected user.
    public boolean isTokenValid(String token, UUID userId) {
        try {
            UUID tokenUserId = extractUserId(token);
            return tokenUserId.equals(userId);
        } catch (JwtException | IllegalArgumentException exception) {
            return false;
        }
    }

    // Parse and verify the token signature.
    private Claims extractClaims(String token) {
        return Jwts.parser()
                .verifyWith(secretKey)
                .build()
                .parseSignedClaims(token)
                .getPayload();
    }

    public long getAccessTokenExpirationSeconds() {
        return tokenProperties.accessTokenExpiry().toSeconds();
    }
}

