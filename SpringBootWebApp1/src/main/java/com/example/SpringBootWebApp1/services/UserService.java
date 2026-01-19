package com.example.SpringBootWebApp1.services;

import com.example.SpringBootWebApp1.entities.User;

import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

public interface UserService {
    boolean registerUser(User user);

    User authenticate(String name, String email, String password);

    // UserService
    User findByEmail(String email);

    boolean IfregisterUser(User user);

    // Validate login
    User validateUser(String email, String password);


}
