package com.techparts.entity;

/**
 * Lifecycle states of a customer order.
 * Transitions: PENDING → PROCESSING → SHIPPED → DELIVERED
 * At any point before SHIPPED the order may move to CANCELLED.
 */
public enum OrderStatus {
    PENDING,
    PROCESSING,
    SHIPPED,
    DELIVERED,
    CANCELLED
}
