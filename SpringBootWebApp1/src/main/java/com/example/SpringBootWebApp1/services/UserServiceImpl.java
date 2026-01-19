package com.example.SpringBootWebApp1.services;

import com.example.SpringBootWebApp1.entities.User;
import com.example.SpringBootWebApp1.repositories.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserRepository userRepository;

    @Override
    public User findByEmail(String email) {
        return userRepository.findByEmail(email);
    }

    @Override
    public boolean IfregisterUser(User user) {
        return false;
    }

    @Override
    public boolean registerUser(User user) {
        // Check if user already exists
        if (userRepository.existsByEmail(user.getEmail())) {
            return false; // user already exists
        }

        userRepository.save(user); // save to database
        return true;
    }

    @Override
    public User authenticate(String name, String email, String password) {
        return userRepository.findByNameAndEmailAndPassword(name, email, password);
    }

    @Override
    public User validateUser(String email, String password) {
        User user = userRepository.findByEmail(email);
        if (user != null && user.getPassword().equals(password)) {
            return user;
        }
        return null;
    }
}
