package com.example.demo.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

@Service
public class EmailService {

    @Autowired
    private JavaMailSender mailSender;

    public void sendContactEmail(String name, String email, String message) {
        SimpleMailMessage mailMessage = new SimpleMailMessage();
        mailMessage.setTo("houserentalcompanytest@gmail.com");
        mailMessage.setFrom(email);
        mailMessage.setSubject("New Contact Form Submission from " + name);
        mailMessage.setText("Name: " + name + "\n\nEmail: " + email + "\n\nMessage:\n" + message);
        System.out.println(mailMessage);
        mailSender.send(mailMessage);
    }
}