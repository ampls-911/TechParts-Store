package com.techparts.entity;

import lombok.*;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.mapping.Document;
import org.springframework.data.mongodb.core.mapping.DocumentReference;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * A single product offered in the store.
 * Stored in the "products" MongoDB collection.
 *
 * The {@code category} field is a {@code @DocumentReference} — MongoDB stores
 * only the Category's ObjectId and Spring Data resolves it on read.
 *
 * {@code featured} controls whether the product appears on the homepage.
 */
@Document(collection = "products")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@ToString(exclude = "category")
@EqualsAndHashCode(exclude = "category")
public class Product {

    @Id
    private String id;

    private String name;
    private String description;
    private BigDecimal price;
    private int stockQuantity;
    private String imageUrl;
    private String brand;
    private String model;

    /**
     * Cross-collection reference to Category.
     * MongoDB stores the ObjectId; Spring Data resolves the full Category on read.
     */
    @DocumentReference
    private Category category;

    private boolean featured;

    @CreatedDate
    private LocalDateTime createdAt;
}
