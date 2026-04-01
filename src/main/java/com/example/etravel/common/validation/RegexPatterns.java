package com.example.etravel.common.validation;

public final class RegexPatterns {
    private RegexPatterns() {}

    public static final String PASSWORD_PATTERN = "^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z]).{8,}$";
    public static final String PHONE_NUMBER_PATTERN = "^\\+?[1-9]\\d{1,14}$";
}