package com.techparts.repository;

import com.techparts.entity.Category;
import com.techparts.entity.Product;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.data.mongodb.repository.Query;

import java.util.List;

/**
 * MongoDB repository for Product documents.
 *
 * Custom search queries use MongoDB's $regex operator for case-insensitive
 * full-text-style matching across name, brand, and model fields.
 */
public interface ProductRepository extends MongoRepository<Product, String> {

    /** Homepage — featured products only. */
    List<Product> findByFeaturedTrue();

    /** Filter by category (paginated). */
    Page<Product> findByCategory(Category category, Pageable pageable);

    /**
     * Case-insensitive keyword search across name, brand, and model.
     * MongoDB $regex is used instead of SQL LIKE.
     */
    @Query("{ '$or': [ " +
           "{ 'name':  { '$regex': ?0, '$options': 'i' } }, " +
           "{ 'brand': { '$regex': ?0, '$options': 'i' } }, " +
           "{ 'model': { '$regex': ?0, '$options': 'i' } } " +
           "] }")
    Page<Product> searchByKeyword(String keyword, Pageable pageable);

    /**
     * Keyword search scoped to a specific category.
     * The category field is stored as a @DocumentReference (ObjectId reference),
     * so we match by category.$id using the category's id string.
     */
    @Query("{ 'category.$id': { '$oid': ?1 }, '$or': [ " +
           "{ 'name':  { '$regex': ?0, '$options': 'i' } }, " +
           "{ 'brand': { '$regex': ?0, '$options': 'i' } }, " +
           "{ 'model': { '$regex': ?0, '$options': 'i' } } " +
           "] }")
    Page<Product> searchByKeywordAndCategory(String keyword, String categoryId, Pageable pageable);

    /** Related products — same category, excluding the given product id, max 4. */
    List<Product> findTop4ByCategoryAndIdNot(Category category, String id);
}
