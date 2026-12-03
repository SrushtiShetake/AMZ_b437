package com.example.demo.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.model.Customer;
import com.example.demo.repo.CustomerRepo;

@Service
public class CustomerService {

	@Autowired
	CustomerRepo customerRepo;
	public Customer verifyLoginCred(String username, String password) {
		
		return customerRepo.findByUsernameAndPassword(username,password);
	}
	
	public Customer RegisterCustomer(String name, String email,
	        String mobile, String username, String address,
	        String password) {

	    Customer customer = new Customer();

	    customer.setName(name);
	    customer.setEmail(email);
	    customer.setMobile(mobile);
	    customer.setUsername(username);
	    customer.setAddress(address);
	    customer.setPassword(password);

	    return customerRepo.save(customer);
	}
	
	
	public Customer getCustomerById(int cid) {
	    return customerRepo.findById(cid).orElse(null);
	}
}
