package com.example.demo.service;

import com.example.demo.entity.Property;
import com.example.demo.repository.PropertyRepo;
import com.example.demo.response.PropertyResponse;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;

import java.util.Optional;
import java.util.List;

public class PropertyService {

    @Autowired
    private PropertyRepo propertyRepo;

    @Autowired
    private ModelMapper mapper;

    public PropertyResponse getPropertyById(int id) {
        Optional<Property> propertyOpt = propertyRepo.findById(id);
        Property property = propertyOpt.orElseThrow(() -> new RuntimeException("Property not found"));
        System.out.println("DB entity (Property) from repo: " + property);
        PropertyResponse propertyResponse = mapper.map(property, PropertyResponse.class);
        System.out.println("DB mapped to PropertyResponse: " + propertyResponse);
        return propertyResponse;
    }

    public List<Property> getAllProperties() {
        return propertyRepo.findAll();
    }

    public Property saveProperty(Property property) {
        return propertyRepo.save(property);
    }

    public void deletePropertyById(Integer id) {
        if (!propertyRepo.existsById(id)) {
            throw new RuntimeException("Property not found");
        }

        propertyRepo.deleteById(id);
    }
}
