package com.example.etravel.business.api;

import com.example.etravel.business.dto.BusinessOwnerDto;
import com.example.etravel.business.dto.ContractRequestDto;
import com.example.etravel.business.dto.ContractResponseDto;
import com.example.etravel.business.service.ContractService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/business/contracts")
@RequiredArgsConstructor
public class ContractController {

    private final ContractService contractService;

    @PostMapping("/owners")
    public ResponseEntity<BusinessOwnerDto> createOwner(@Valid @RequestBody BusinessOwnerDto dto) {
        return new ResponseEntity<>(contractService.createBusinessOwner(dto), HttpStatus.CREATED);
    }

    @PostMapping
    public ResponseEntity<ContractResponseDto> createContract(@Valid @RequestBody ContractRequestDto dto) {
        return new ResponseEntity<>(contractService.createContract(dto), HttpStatus.CREATED);
    }
}