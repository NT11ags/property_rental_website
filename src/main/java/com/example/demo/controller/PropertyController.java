package com.example.demo.controller;

import org.springframework.web.bind.annotation.RequestBody;
import com.example.demo.response.PropertyResponse;
import com.example.demo.service.PropertyService;
import com.example.demo.entity.Property;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RestController;
import java.util.List;
import org.springframework.web.bind.annotation.DeleteMapping;

@RestController
public class PropertyController {

    @Autowired
    private PropertyService propertyService;

    @GetMapping("/properties/{id}")
    private ResponseEntity<PropertyResponse> getPropertyDetails(@PathVariable("id") int id) {
        PropertyResponse property = propertyService.getPropertyById(id);
        return ResponseEntity.status(HttpStatus.OK).body(property);
    }

    @GetMapping("/properties")
    public List<Property> getAllProperties() {
        return propertyService.getAllProperties();
    }

    @PostMapping("/properties")
    public Property addProperty(@RequestBody Property property) {
        return propertyService.saveProperty(property);
    }

    @DeleteMapping("/properties/{id}")
    public ResponseEntity<Void> deleteProperty(@PathVariable("id") Integer id) {
        propertyService.deletePropertyById(id);
        return ResponseEntity.status(HttpStatus.NO_CONTENT).build();
    }

}