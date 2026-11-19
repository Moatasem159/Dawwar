package com.backend.dawwar.features.auth.service;

import com.backend.dawwar.features.auth.dto.response.AuthResponse;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.UUID;

@Service
public interface RefreshTokenService {
    public AuthResponse issueTokens(UUID userId);
    public AuthResponse refresh(String rawRefreshToken);
    public void revoke(String rawRefreshToken);

}
