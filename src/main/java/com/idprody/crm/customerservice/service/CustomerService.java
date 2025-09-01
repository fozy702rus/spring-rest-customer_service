package com.idprody.crm.customerservice.service;

import com.idprody.crm.customerservice.model.Customer;
import java.util.List;
import java.util.Optional;

public interface CustomerService {

    public List<Customer> findAll();

    public Optional<Customer> findById(Long id);

    public Customer save(Customer customer);

    public Customer update(Customer customer);

    public void deleteById(Long id);
}