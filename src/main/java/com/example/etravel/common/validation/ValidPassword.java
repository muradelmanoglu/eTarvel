package com.example.etravel.common.validation;

import jakarta.validation.Constraint;
import jakarta.validation.Payload;
import java.lang.annotation.*;

@Documented
@Constraint(validatedBy = PasswordValidator.class)
@Target({ElementType.FIELD, ElementType.PARAMETER})
@Retention(RetentionPolicy.RUNTIME)
public @interface ValidPassword {
    String message() default "Şifrə ən azı 8 simvol olmalı, tərkibində bir böyük hərf, bir kiçik hərf və bir rəqəm olmalıdır";
    Class<?>[] groups() default {};
    Class<? extends Payload>[] payload() default {};
}