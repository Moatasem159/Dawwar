package com.backend.dawwar.core.security.jwt;
import com.backend.dawwar.features.auth.service.token.TokenProperties;
import com.backend.dawwar.features.user.entity.DawwarUser;
import com.backend.dawwar.features.user.repository.DawwarUserRepository;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.JwtException;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.io.Decoders;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import org.springframework.stereotype.Service;

import javax.crypto.spec.SecretKeySpec;
import java.util.Date;
import java.util.UUID;
@Service
@RequiredArgsConstructor
public class JwtService {
    private final TokenProperties tokenProperties;

    private static final String HMAC_ALGORITHM = "HmacSHA256";
    // Generate a JWT access token for a user.
    public String generateAccessToken(DawwarUser user) {
        Date now = new Date();
        Date expiration = new Date(now.getTime() + tokenProperties.accessTokenExpiry().toMillis());
        SecretKeySpec key = new SecretKeySpec(
                Decoders.BASE64.decode(tokenProperties.secret()),
                HMAC_ALGORITHM
        );
        return Jwts.builder().issuer("Dawwar")
                .subject("Access Token")
                .claim("userId", user.getId())
                .claim("role", user.getRole().getName())
                .issuedAt(now)
                .expiration(expiration)
                .signWith(key)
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
    public Claims extractClaims(String token) {
        SecretKeySpec key = new SecretKeySpec(
                Decoders.BASE64.decode(tokenProperties.secret()),
                HMAC_ALGORITHM
        );
        return Jwts.parser()
                .verifyWith(key)
                .build()
                .parseSignedClaims(token)
                .getPayload();
    }


}

