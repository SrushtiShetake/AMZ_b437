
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

    // Get All Products
    public List<Product> getAllProducts() {

        return productRepo.findAll();
    }

    // Add Product
    public Product addProduct(Product product) {

        return productRepo.save(product);
    }

    // Get Product By ID
    public Product getProductById(int pid) {

        return productRepo.findById(pid).orElse(null);
    }

    // Delete Product
    public void deleteProduct(int pid) {

        productRepo.deleteById(pid);
    }

}
