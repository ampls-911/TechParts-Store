package com.techparts.entity;

import lombok.*;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.mapping.Document;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 * A placed customer order.
 * userId is stored as a plain String. Customer name/email are denormalized
 * into the order so the admin view always shows the correct info even if
 * the user account is later modified.
 */
@Document(collection = "orders")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@ToString(exclude = "items")
@EqualsAndHashCode(exclude = "items")
public class Order {

    @Id
    private String id;

    /** Plain String reference to the User document. */
    private String userId;

    /** Denormalized customer info — snapshot at order creation time. */
    private String customerFirstName;
    private String customerLastName;
    private String customerEmail;

    @CreatedDate
    private LocalDateTime orderDate;

    private OrderStatus status;
    private String shippingAddress;
    private BigDecimal totalPrice;

    /** Fully embedded order line items. */
    @Builder.Default
    private List<OrderItem> items = new ArrayList<>();
}
