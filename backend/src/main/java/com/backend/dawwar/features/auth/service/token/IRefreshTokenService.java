package com.backend.dawwar.features.auth.service.token;

import com.backend.dawwar.features.auth.dto.response.TokenResponseDto;
import org.springframework.stereotype.Service;

import java.util.UUID;

@Service
public interface IRefreshTokenService {
    TokenResponseDto issueTokens(UUID userId);

    TokenResponseDto refresh(String rawRefreshToken);
    void revoke(String rawRefreshToken);
}
