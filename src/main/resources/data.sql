DROP TABLE IF EXISTS property;

CREATE TABLE property (
    id INT AUTO_INCREMENT PRIMARY KEY,
    address TEXT,
    description TEXT,
    bedrooms INT,
    photos TEXT,
    EPC_certificate TEXT,
    gas_safety_certificate TEXT,
    property_type CHAR(10),
    location CHAR(15),
    rent INT
);

INSERT INTO property
(address, description, bedrooms, photos, EPC_certificate, gas_safety_certificate, property_type, location, rent)
VALUES
('48 Moor Lane, Lacente', 'Period terraced house.', 4, 'property_01.jpeg', 'example_EPC_certificate.jpg', 'example_gas_safety_certificate.png', 'House', 'Lacente', 3000.00),
('The Oaks, 2 Meadow Close, Lacente', 'Spacious countryside mansion.', 8, 'property_02.jpeg', 'example_EPC_certificate.jpg', 'example_gas_safety_certificate.png', 'Mansion', 'Lacente', 10000.00),
('8 River View, Lacente', 'Rustic and charming countryside cottage.', 1, 'property_03.jpeg', 'example_EPC_certificate.jpg', 'example_gas_safety_certificate.png', 'Cottage', 'Lacente', 1000.00),

('The Field, 22 Oak Street, Rarehaven', 'Countryside teepee.', 1, 'property_04.jpeg', 'example_EPC_certificate.jpg', 'example_gas_safety_certificate.png', 'Other', 'Rarehaven', 1500.00),
('10 Elm Road, Rarehaven', 'Modern suburban home.', 6, 'property_05.jpeg', 'example_EPC_certificate.jpg', 'example_gas_safety_certificate.png', 'House', 'Rarehaven', 5000.00),

('5 Hill Lane, Fristi', 'Compact city apartment with on-site gym and concierge.', 1, 'property_06.jpeg', 'example_EPC_certificate.jpg', 'example_gas_safety_certificate.png', 'Apartment', 'Fristi', 900.00),
('77 King Street, Fristi', 'Central luxury flat.', 2, 'property_07.jpeg', 'example_EPC_certificate.jpg', 'example_gas_safety_certificate.png', 'Flat', 'Fristi', 2200.00),

('14 Green Way, Mere', 'Family-friendly home.', 12, 'property_08.jpeg', 'example_EPC_certificate.jpg', 'example_gas_safety_certificate.png', 'House', 'Mere', 6500.00),
('The Field, Lake View, Mere', 'Tiny house with scenic views.', 1, 'property_09.jpeg', 'example_EPC_certificate.jpg', 'example_gas_safety_certificate.png', 'Other', 'Mere', 1700.00),
('33 Meadow Court, Mere', 'Modern build in residential area.', 3, 'property_10.jpeg', 'example_EPC_certificate.jpg', 'example_gas_safety_certificate.png', 'House', 'Mere', 5000.00);