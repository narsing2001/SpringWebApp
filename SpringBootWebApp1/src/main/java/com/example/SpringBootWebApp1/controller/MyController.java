package com.example.SpringBootWebApp1.controller;

import com.example.SpringBootWebApp1.entities.User;
import com.example.SpringBootWebApp1.services.UserService;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class MyController {

    @Autowired
    private UserService userService;

    // ================= REGISTER =================
    @GetMapping("/regMenu")
    public String showRegisterForm(Model model) {
        if (!model.containsAttribute("user")) {
            model.addAttribute("user", new User());
        }
        return "register"; // register.jsp
    }

    @PostMapping("/validForm")
    public String registerUser(
            @Valid @ModelAttribute("user") User user, BindingResult result, RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute("errorMsg", "Please correct the errors in the form!");
            return "redirect:/regMenu";
        }

        boolean isRegistered = userService.IfregisterUser(user);
        if (isRegistered) {
            redirectAttributes.addFlashAttribute("successMsg", "Registration successful! Please login.");
            return "redirect:/login";
        } else {
            redirectAttributes.addFlashAttribute("errorMsg", "User already exists! Try with a different email.");
            return "redirect:/regMenu";
        }
    }

    @PostMapping("/validForm1")
    public String registerUser1(@Valid @ModelAttribute("user") User user,
                                BindingResult result, RedirectAttributes redirectAttributes) {

        // 1️⃣ Validate form
        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute("errorMsg", "Please correct the errors in the form!");
            return "redirect:/regMenu";
        }

        // 2️⃣ Attempt to register in the database
        boolean isRegistered = userService.registerUser(user); // <- use registerUser (DB-backed)

        // 3️⃣ Check registration result
        if (isRegistered) {
            redirectAttributes.addFlashAttribute("successMsg", "Registration successful! Please login.");
            return "redirect:/login";
        } else {
            redirectAttributes.addFlashAttribute("errorMsg", "User already exists! Try with a different email.");
            return "redirect:/regMenu";
        }
    }

    // ================= LOGIN =================
    @GetMapping("/login")
    public String showLoginPage(Model model) {
        if (!model.containsAttribute("user")) {
            model.addAttribute("user", new User());
        }
        return "login"; // login.jsp
    }

    @PostMapping("/login")
    public String loginUser(@RequestParam("email") String email, @RequestParam("password") String password,
                            HttpSession session, RedirectAttributes redirectAttributes) {
        // Validate user using UserService
        User user = userService.validateUser(email, password);

        if (user != null) {
            // Login successful: store user in session
            session.setAttribute("loggedInUser", user);
            return "redirect:/homePage";
        } else {
            // Login failed: redirect back to login with error
            redirectAttributes.addFlashAttribute("errorMsg", "Invalid email or password");
            return "redirect:/login";
        }
    }

    // ================= HOME =================
    @GetMapping("/homePage")
    public String showHomePage(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");

        if (loggedInUser == null) {
            return "redirect:/login";
        }

        model.addAttribute("user", loggedInUser);
        return "home"; // home.jsp
    }


    // ================= LOGOUT  controller return the page of the login=================
    @GetMapping("/logout")
    public String logoutUser(HttpSession session, RedirectAttributes redirectAttributes) {
        // Invalidate the session to log out the user
        session.invalidate();

        // Optionally, add a flash message
        redirectAttributes.addFlashAttribute("successMsg", "You have been logged out successfully.");

        // Redirect to login page
        return "redirect:/login";
    }

}
