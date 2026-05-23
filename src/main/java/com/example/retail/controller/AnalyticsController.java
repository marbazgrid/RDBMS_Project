package com.example.retail.controller;

import com.example.retail.service.AnalyticsService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/analytics")
@RequiredArgsConstructor
public class AnalyticsController {

    private final AnalyticsService analyticsService;

    @GetMapping("/top-customers")
    public List<Object[]> topCustomers() {
        return analyticsService.getTopCustomers();
    }

    @GetMapping("/top-employees")
    public List<Object[]> topEmployees() {
        return analyticsService.getTopEmployees();
    }
}