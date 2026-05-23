package com.example.retail.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.retail.entity.Customer;

public interface CustomerRepository extends JpaRepository<Customer, Long> {
}