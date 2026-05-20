package com.example.demo.response;

public class PropertyResponse {

    private int id;
    private String description;
    private String address;
    private String bedrooms;
    private String photos;
    private String epcCertificate;
    private String gasSafetyCertificate;
    private String propertyType;
    private String location;
    private Double rent;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getBedrooms() { return bedrooms; }
    public void setBedrooms(String bedrooms) { this.bedrooms = bedrooms; }

    public String getPhotos() { return photos; }
    public void setPhotos(String photos) { this.photos = photos; }

    public String getEpcCertificate() { return epcCertificate; }
    public void setEpcCertificate(String epcCertificate) { this.epcCertificate = epcCertificate; }

    public String getGasSafetyCertificate() { return gasSafetyCertificate; }
    public void setGasSafetyCertificate(String gasSafetyCertificate) { this.gasSafetyCertificate = gasSafetyCertificate; }

    public String getPropertyType() { return propertyType; }
    public void setPropertyType(String propertyType) { 
        if (propertyType != null) {
            if (propertyType.equalsIgnoreCase("C")) {
                this.propertyType = "commercial";
            } else if (propertyType.equalsIgnoreCase("R")) {
                this.propertyType = "residential";
            } else {
                this.propertyType = propertyType;
            }
        } else {
            this.propertyType = null;
        }
    }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public Double getRent() { return rent; }
    public void setRent(Double rent) { this.rent = rent; }

    @Override
    public String toString() {
        return "PropertyResponse{" +
                "id=" + id +
                ", description='" + description + '\'' +
                ", address='" + address + '\'' +
                ", bedrooms='" + bedrooms + '\'' +
                ", photos='" + photos + '\'' +
                ", epcCertificate='" + epcCertificate + '\'' +
                ", gasSafetyCertificate='" + gasSafetyCertificate + '\'' +
                ", propertyType='" + propertyType + '\'' +
                ", location='" + location + '\'' +
                ", rent=" + rent +
                '}';
    }
}
