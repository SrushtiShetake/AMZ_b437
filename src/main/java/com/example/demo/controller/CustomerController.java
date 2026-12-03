package com.example.demo.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.example.demo.model.Customer;
import com.example.demo.service.CustomerService;

import jakarta.servlet.http.HttpSession;

@Controller
public class CustomerController {

	@Autowired
	CustomerService customerService;
	
	@PostMapping("/verify-login")
	public String verifyLoginCred(String username, String password ,Model model ,HttpSession session) {
		Customer customer=customerService.verifyLoginCred( username,  password);
		if(customer!=null) {
			session.setAttribute("cid", customer.getCid());
			if(customer.getUsername().contentEquals("admin"))
			{
			session.setAttribute("role", "admin");
			}
			else {
				session.setAttribute("role", "user");
			}
			model.addAttribute("msg", username+": login Successfull!!!");
		return "home";
	}
		model.addAttribute("msg", username+": login Failed*******");
		return "login";
	}
	
	@PostMapping("/register-customer")
	public String RegisterCustomer(String username, String password ,String name, String address , String email, String mobile,Model model ) {
		Customer customer=customerService.RegisterCustomer( username,  password, name, email, mobile, address);
		if(customer!=null) {
			model.addAttribute("msg", username+": Registration Successfull!!!");
		return "login";
	}
		model.addAttribute("msg", username+": Registration Failed*******");
		return "register";
	}
	
	
	@GetMapping("/profile")
	public String getProfile(HttpSession session, Model model) {

	    Integer cid = (Integer) session.getAttribute("cid");

	    if (cid == null) {
	        return "login";
	    }

	    Customer customer = customerService.getCustomerById(cid);

	    model.addAttribute("customer", customer);

	    return "profile";
	}
	
}
