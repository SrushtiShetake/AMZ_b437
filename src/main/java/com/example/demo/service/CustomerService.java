
package com.example.demo.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.model.Customer;
import com.example.demo.repo.CustomerRepo;

@Service
public class CustomerService {

    @Autowired
    private CustomerRepo customerRepo;

    // Verify Login Credentials
    public Customer verifyLoginCred(
            String username, String password) {

        return customerRepo.findByUsernameAndPassword(
                username, password);
    }

    // Register Customer
    public Customer registerCustomer(
            String username,
            String password,
            String name,
            String address,
            String email,
            String mobile) {

        Customer customer = new Customer();

        customer.setUsername(username);
        customer.setPassword(password);
        customer.setName(name);
        customer.setAddress(address);
        customer.setEmail(email);
        customer.setMobile(mobile);

        return customerRepo.save(customer);
    }

    // Get Customer By ID
    public Customer getCustomerById(int cid) {

        return customerRepo.findById(cid).orElse(null);
    }

}
