package com.example.etravel.business.service;

import com.example.etravel.business.dto.BusinessOwnerDto;
import com.example.etravel.business.dto.ContractRequestDto;
import com.example.etravel.business.dto.ContractResponseDto;

public interface ContractService {
    BusinessOwnerDto createBusinessOwner(BusinessOwnerDto dto);
    ContractResponseDto createContract(ContractRequestDto dto);
}