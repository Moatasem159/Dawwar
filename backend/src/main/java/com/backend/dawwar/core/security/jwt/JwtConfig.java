package com.backend.dawwar.core.security.jwt;
import com.backend.dawwar.features.auth.service.token.TokenProperties;
import io.jsonwebtoken.io.Decoders;
import io.jsonwebtoken.security.Keys;
import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
@Configuration
@RequiredArgsConstructor
public class JwtConfig {
    private  final TokenProperties tokenProperties;
    @Bean("jwtSecretKey")
    public SecretKey jwtSecretKey() {
        return Keys.hmacShaKeyFor(tokenProperties.secret().getBytes(StandardCharsets.UTF_8));
    }
}