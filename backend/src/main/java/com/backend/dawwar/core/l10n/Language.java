package com.backend.dawwar.core.l10n;
import java.util.Locale;

/**
 * Languages the API can respond in. Resolved from the request's Accept-Language header
 */
public enum Language {
    EN(Locale.ENGLISH),
    AR(Locale.of("ar"));

    private final Locale locale;
    Language(Locale locale) {
        this.locale = locale;
    }
    public Locale locale() {
        return locale;
    }
    public static Language from(Locale locale) {
        return locale != null && AR.locale.getLanguage().equals(locale.getLanguage()) ? AR : EN;
    }
    public String pick(String english, String arabic) {
        return this == AR ? arabic : english;
    }
    /** Display name of a CLDR/ISO 3166-1 region code (e.g. AE) in this language, from the JDK's locale data. */
    public String countryName(String regionCode) {
        return Locale.of("", regionCode).getDisplayCountry(locale);
    }
}
