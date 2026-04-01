package com.example.etravel.business.service;

import com.example.etravel.business.domain.BusinessOwner;
import com.example.etravel.business.domain.Contract;
import com.example.etravel.business.domain.Establishment;
import com.example.etravel.business.dto.BusinessOwnerDto;
import com.example.etravel.business.dto.ContractRequestDto;
import com.example.etravel.business.dto.ContractResponseDto;
import com.example.etravel.business.repository.BusinessOwnerRepository;
import com.example.etravel.business.repository.ContractRepository;
import com.example.etravel.business.repository.EstablishmentRepository;
import com.example.etravel.common.util.StringUtils;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class ContractServiceImpl implements ContractService {

    private final BusinessOwnerRepository businessOwnerRepository;
    private final ContractRepository contractRepository;
    private final EstablishmentRepository establishmentRepository;

    @Override
    @Transactional
    public BusinessOwnerDto createBusinessOwner(BusinessOwnerDto dto) {
        BusinessOwner owner = new BusinessOwner();
        owner.setCompanyName(dto.companyName());
        owner.setTaxNumber(dto.taxNumber());
        owner.setContactPhone(dto.contactPhone());

        owner = businessOwnerRepository.save(owner);
        return new BusinessOwnerDto(owner.getId(), owner.getCompanyName(), owner.getTaxNumber(), owner.getContactPhone());
    }

    @Override
    @Transactional
    public ContractResponseDto createContract(ContractRequestDto dto) {
        BusinessOwner owner = businessOwnerRepository.findById(dto.businessOwnerId())
                .orElseThrow(() -> new RuntimeException("Biznes sahibi tapılmadı!"));

        Establishment establishment = establishmentRepository.findById(dto.establishmentId())
                .orElseThrow(() -> new RuntimeException("Məkan tapılmadı!"));

        Contract contract = new Contract();
        contract.setBusinessOwner(owner);
        contract.setEstablishment(establishment);
        contract.setCommissionPercentage(dto.commissionPercentage());
        contract.setStartDate(dto.startDate());
        contract.setEndDate(dto.endDate());
        contract.setIsActive(true);

        contract.setContractNumber(StringUtils.generateUniqueContractNumber());

        contract = contractRepository.save(contract);

        return new ContractResponseDto(
                contract.getId(),
                contract.getContractNumber(),
                owner.getCompanyName(),
                establishment.getName(),
                contract.getCommissionPercentage(),
                contract.getStartDate(),
                contract.getEndDate(),
                contract.getIsActive()
        );
    }
}