package com.example.demo.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.model.Product;
import com.example.demo.repo.ProductRepo;

@Service
public class ProductService {

    @Autowired
    private ProductRepo productRepo;

    // Display all products
    public List<Product> getAllProducts() {
        return productRepo.findAll();
    }

    // Display products by category
    public List<Product> getProductsByCategory(String category) {
        return productRepo.findByCategory(category);
    }

    // Search products by name
    public List<Product> searchProduct(String keyword) {
        return productRepo.findByProductNameContaining(keyword);
    }

    // Search by category and product name
    public List<Product> searchByCategoryAndName(
            String category, String keyword) {

        return productRepo.findByCategoryAndProductNameContaining(
                category, keyword);
    }

    // Get product by ID
    public Product getProductById(int pid) {
        return productRepo.findById(pid).orElse(null);
    }

    // Add product
    public Product addProduct(Product product) {
        return productRepo.save(product);
    }

    // Delete product
    public void deleteProduct(int pid) {
        productRepo.deleteById(pid);
    }
}