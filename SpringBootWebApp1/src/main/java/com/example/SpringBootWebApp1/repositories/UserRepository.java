package com.example.SpringBootWebApp1.repositories;

import com.example.SpringBootWebApp1.entities.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {
    User findByNameAndEmailAndPassword(String name, String email, String password);

    User findByEmail(String email);

    boolean existsByEmail(String email);


}
