package com.example.etravel.auth.mapper;

import com.example.etravel.auth.domain.User;
import com.example.etravel.auth.dto.RegisterRequest;
import org.mapstruct.Mapper;

@Mapper(componentModel = "spring")
public interface AuthMapper {

    User toUserEntity(RegisterRequest request);
}