package com.example.retail.service;

import com.example.retail.repository.OrderRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class AnalyticsService {

    private final OrderRepository orderRepository;

    public List<Object[]> getTopCustomers() {
        return orderRepository.topCustomers();
    }

    public List<Object[]> getTopEmployees() {
        return orderRepository.topEmployees();
    }
}