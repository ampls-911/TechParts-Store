package com.techparts.service;

import com.techparts.dto.ProductFormDTO;
import com.techparts.entity.Product;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.List;

/**
 * Contract for product catalogue operations.
 * IDs are Strings (MongoDB ObjectId hex).
 */
public interface ProductService {

    Page<Product> findAllPaginated(Pageable pageable);

    /**
     * Search / filter products.
     * When both keyword and categoryId are provided both constraints apply.
     */
    Page<Product> searchProducts(String keyword, String categoryId, Pageable pageable);

    /** Single product by id — throws ResourceNotFoundException if absent. */
    Product findById(String id);

    /** Up to 4 products from the same category, excluding the given product id. */
    List<Product> findRelated(String productId, String categoryId);

    List<Product> findFeatured();

    Product create(ProductFormDTO dto);

    Product update(String id, ProductFormDTO dto);

    void delete(String id);

    long count();
}
