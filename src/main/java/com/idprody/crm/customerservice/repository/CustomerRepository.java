package com.idprody.crm.customerservice.repository;

import com.idprody.crm.customerservice.model.Customer;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CustomerRepository extends JpaRepository<Customer, Long> {

}