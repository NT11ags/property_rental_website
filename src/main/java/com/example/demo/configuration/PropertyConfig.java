// This provides necessary bean functionality
package com.example.demo.configuration;

import com.example.demo.service.PropertyService;
import org.modelmapper.ModelMapper;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class PropertyConfig {

    @Bean
    public PropertyService propertyBean() {
        return new PropertyService();
    }

    @Bean
    public ModelMapper modelMapperBean() {
        return new ModelMapper();
    }

}