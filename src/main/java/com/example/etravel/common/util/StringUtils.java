package com.example.etravel.common.util;

import java.util.UUID;

public final class StringUtils {

    private StringUtils() {}

    // Avtomatik random müqavilə nömrəsi yaradır (məs: CONT-A8B9C1D2)
    public static String generateUniqueContractNumber() {
        return "CONT-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
    }

    // Gələn sözün ilk hərfini böyük edir (Məs: "murad" -> "Murad")
    public static String capitalizeFirstLetter(String input) {
        if (input == null || input.isEmpty()) {
            return input;
        }
        return input.substring(0, 1).toUpperCase() + input.substring(1).toLowerCase();
    }
}