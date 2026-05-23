package com.example.retail.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.example.retail.entity.Order;

public interface OrderRepository extends JpaRepository<Order, Long> {

    @Query(value = """
            SELECT
                c.first_name,
                SUM(o.total_amount) AS total_spent
            FROM orders o
            JOIN customers c
            ON c.customer_id = o.customer_id
            GROUP BY c.first_name
            ORDER BY total_spent DESC
            LIMIT 5
            """, nativeQuery = true)
    List<Object[]> topCustomers();

    @Query(value = """
            SELECT
                e.full_name,
                SUM(o.total_amount) AS sales
            FROM orders o
            JOIN employees e
            ON e.employee_id = o.employee_id
            GROUP BY e.full_name
            ORDER BY sales DESC
            """, nativeQuery = true)
    List<Object[]> topEmployees();
}