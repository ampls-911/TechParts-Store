package com.techparts.dto;

import jakarta.validation.constraints.*;
import lombok.Data;

import java.math.BigDecimal;

/**
 * Form-backing object for the admin product add/edit form.
 * Decouples the form from the Product entity, which is good practice when
 * certain entity fields (e.g. createdAt, category object) should not be
 * directly bound from user input.
 */
@Data
public class ProductFormDTO {

    /** Null when creating a new product; populated when editing an existing one. */
    private String id;

    @NotBlank(message = "Product name is required")
    private String name;

    @NotBlank(message = "Brand is required")
    private String brand;

    @NotBlank(message = "Model is required")
    private String model;

    @NotBlank(message = "Description is required")
    private String description;

    @NotNull(message = "Price is required")
    @DecimalMin(value = "0.01", message = "Price must be greater than 0")
    private BigDecimal price;

    @NotNull(message = "Stock quantity is required")
    @Min(value = 0, message = "Stock quantity cannot be negative")
    private Integer stockQuantity;

    private String imageUrl;

    @NotBlank(message = "Please select a category")
    private String categoryId;

    private boolean featured;
}
