package com.example.retail.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.retail.entity.Product;

public interface ProductRepository extends JpaRepository<Product, Long> {
}