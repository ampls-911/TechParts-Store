package com.techparts.service.impl;

import com.techparts.dto.ProductFormDTO;
import com.techparts.entity.Category;
import com.techparts.entity.Product;
import com.techparts.exception.ResourceNotFoundException;
import com.techparts.repository.CategoryRepository;
import com.techparts.repository.ProductRepository;
import com.techparts.service.ProductService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ProductServiceImpl implements ProductService {

    private final ProductRepository productRepository;
    private final CategoryRepository categoryRepository;

    @Override
    public Page<Product> findAllPaginated(Pageable pageable) {
        return productRepository.findAll(pageable);
    }

    @Override
    public Page<Product> searchProducts(String keyword, String categoryId, Pageable pageable) {
        boolean hasKeyword  = keyword    != null && !keyword.isBlank();
        boolean hasCategory = categoryId != null && !categoryId.isBlank();

        if (hasCategory) {
            Category category = categoryRepository.findById(categoryId)
                    .orElseThrow(() -> new ResourceNotFoundException("Category", categoryId));
            if (hasKeyword) {
                // Pass the raw categoryId string so the @Query can use it as an ObjectId match.
                return productRepository.searchByKeywordAndCategory(keyword, categoryId, pageable);
            }
            return productRepository.findByCategory(category, pageable);
        }

        if (hasKeyword) {
            return productRepository.searchByKeyword(keyword, pageable);
        }

        return productRepository.findAll(pageable);
    }

    @Override
    public Product findById(String id) {
        return productRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Product", id));
    }

    @Override
    public List<Product> findRelated(String productId, String categoryId) {
        Category category = categoryRepository.findById(categoryId)
                .orElseThrow(() -> new ResourceNotFoundException("Category", categoryId));
        return productRepository.findTop4ByCategoryAndIdNot(category, productId);
    }

    @Override
    public List<Product> findFeatured() {
        return productRepository.findByFeaturedTrue();
    }

    @Override
    public Product create(ProductFormDTO dto) {
        Category category = categoryRepository.findById(dto.getCategoryId())
                .orElseThrow(() -> new ResourceNotFoundException("Category", dto.getCategoryId()));

        Product product = Product.builder()
                .name(dto.getName())
                .brand(dto.getBrand())
                .model(dto.getModel())
                .description(dto.getDescription())
                .price(dto.getPrice())
                .stockQuantity(dto.getStockQuantity())
                .imageUrl(dto.getImageUrl())
                .category(category)
                .featured(dto.isFeatured())
                .build();

        return productRepository.save(product);
    }

    @Override
    public Product update(String id, ProductFormDTO dto) {
        Product product = findById(id);
        Category category = categoryRepository.findById(dto.getCategoryId())
                .orElseThrow(() -> new ResourceNotFoundException("Category", dto.getCategoryId()));

        product.setName(dto.getName());
        product.setBrand(dto.getBrand());
        product.setModel(dto.getModel());
        product.setDescription(dto.getDescription());
        product.setPrice(dto.getPrice());
        product.setStockQuantity(dto.getStockQuantity());
        product.setImageUrl(dto.getImageUrl());
        product.setCategory(category);
        product.setFeatured(dto.isFeatured());

        return productRepository.save(product);
    }

    @Override
    public void delete(String id) {
        Product product = findById(id);
        productRepository.delete(product);
    }

    @Override
    public long count() {
        return productRepository.count();
    }
}
