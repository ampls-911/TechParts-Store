package com.techparts.service;

import com.techparts.dto.CheckoutDTO;
import com.techparts.entity.Order;
import com.techparts.entity.OrderStatus;
import com.techparts.entity.User;

import java.math.BigDecimal;
import java.util.List;

/**
 * Contract for order lifecycle management.
 * IDs are Strings (MongoDB ObjectId hex).
 */
public interface OrderService {

    /**
     * Convert the user's active cart into a persisted Order.
     * Snapshots each product's price, decrements stock, clears the cart.
     * Throws IllegalStateException if any product is out of stock.
     */
    Order placeOrder(User user, CheckoutDTO checkoutDTO);

    Order findById(String id);

    List<Order> findByUser(User user);

    List<Order> findAll();

    List<Order> findByStatus(OrderStatus status);

    Order updateStatus(String orderId, OrderStatus newStatus);

    List<Order> findRecentOrders();

    /** Total revenue — computed as the sum of all order totals. */
    BigDecimal getTotalRevenue();

    long count();
}
