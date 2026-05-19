package com.techparts.repository;

import com.techparts.entity.Order;
import com.techparts.entity.OrderStatus;
import org.springframework.data.domain.Sort;
import org.springframework.data.mongodb.repository.MongoRepository;

import java.util.List;

public interface OrderRepository extends MongoRepository<Order, String> {

    List<Order> findByUserId(String userId, Sort sort);

    List<Order> findByStatus(OrderStatus status);

    List<Order> findTop5ByOrderByOrderDateDesc();

    long countByUserId(String userId);
}
