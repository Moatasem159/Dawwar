package com.backend.dawwar.core.security.jwt;
import com.backend.dawwar.core.security.UserPrincipal;
import org.springframework.security.authentication.AbstractAuthenticationToken;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.AuthorityUtils;

import java.util.Collection;

public class JwtAuthenticationToken extends AbstractAuthenticationToken {

    private final Object principal;
    private final String credentials;

    // Unauthenticated token received from the request.
    public JwtAuthenticationToken(UserPrincipal principal,String token, Collection<? extends GrantedAuthority> authorities) {
        super(authorities);
        this.principal = principal;
        this.credentials = token;
        setAuthenticated(false);
    }

    // Authenticated token created by the provider.
    private JwtAuthenticationToken(UserPrincipal principal) {
        super(AuthorityUtils.NO_AUTHORITIES);
        this.principal = principal;
        this.credentials = null;
        super.setAuthenticated(true);
    }

    public static JwtAuthenticationToken authenticated(UserPrincipal principal) {
        return new JwtAuthenticationToken(principal);
    }

    @Override
    public Object getPrincipal() {
        return principal;
    }

    @Override
    public String getCredentials() {
        return credentials;
    }

    @Override
    public void setAuthenticated(boolean authenticated) {
        if (authenticated) {
            throw new IllegalArgumentException(
                    "Use the authenticated constructor instead"
            );
        }

        super.setAuthenticated(false);
    }
}
