package com.backend.dawwar.core.util;

public class AppConstants {
    private AppConstants() {
        throw new AssertionError("Utility class cannot be instantiated");
    }
    public static final String AUTHORIZATION = "Authorization";
    public static final String BEARER  = "Bearer ";
    public static final String ROLE_USER = "ROLE_USER";
    public static final String ROLE_ADMIN = "ROLE_ADMIN";
}
