package com.backend.dawwar.features.auth.service.token;
import com.backend.dawwar.features.auth.dto.response.TokenResponseDto;
import com.backend.dawwar.features.user.entity.DawwarUser;
import org.springframework.stereotype.Service;

import java.util.UUID;

@Service
public interface IRefreshTokenService {
    TokenResponseDto generateAuthTokens(DawwarUser userId, String familyId);
    TokenResponseDto refresh(String rawRefreshToken);
    void revoke(String rawRefreshToken);

}
