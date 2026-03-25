package com.anandaholidays.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class HomeController {

    @GetMapping("/test")
    @ResponseBody  // ✅ returns plain text, bypasses JSP completely
    public String test() {
        return "Controller is working!";
    }
    
    
    @GetMapping("/index")
    public String index() {
        return "index";
    }
    
    
    @GetMapping("/tours")
    public String tours() {
        return "tours";
    }


    @GetMapping("/about")
    public String about() {
        return "about";
    }

    @GetMapping("/contact")
    public String contact() {
        return "contact";
    }

    @GetMapping("/destination")
    public String destination() {
        return "destination";
    }
    
    
    @GetMapping("/gallery")
    public String gallery() {
        return "gallery";
    }
    
    
    @GetMapping("/login")
    public String login() {
        return "login";
    }
    
    
    @GetMapping("/admin-dashboard")
    public String admin() {
        return "admin-dashboard";
    }
    
    

    @GetMapping("/tour-description")
    public String tourDescription() {
        return "tour-description"; 
    }
    
    
    
    
}
