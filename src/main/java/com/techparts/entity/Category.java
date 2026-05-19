package com.techparts.entity;

import lombok.*;
import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.index.Indexed;
import org.springframework.data.mongodb.core.mapping.Document;

/**
 * Product category (e.g. CPUs, GPUs, RAM).
 * Stored in the "categories" MongoDB collection.
 *
 * In MongoDB we do not maintain the reverse List<Product> back-reference
 * that existed in the JPA version, as MongoDB queries products by
 * their stored categoryId reference instead of a join.
 */
@Document(collection = "categories")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Category {

    @Id
    private String id;

    @Indexed(unique = true)
    private String name;

    private String description;
    private String imageUrl;
}
