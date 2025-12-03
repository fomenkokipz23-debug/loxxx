CREATE TABLE clients (
    id_client INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(100),
    password VARCHAR(100)
);

CREATE TABLE airports (
    id_airport INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(10),
    name VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE flights (
    id_flight INT AUTO_INCREMENT PRIMARY KEY,
    flight_number VARCHAR(10),
    departure_airport_id INT,
    arrival_airport_id INT,
    price DECIMAL(10,2),
    FOREIGN KEY (departure_airport_id) REFERENCES airports(id_airport),
    FOREIGN KEY (arrival_airport_id) REFERENCES airports(id_airport)
);

CREATE TABLE tickets (
    id_ticket INT AUTO_INCREMENT PRIMARY KEY,
    id_client INT,
    id_flight INT,
    booking_date DATETIME,
    status VARCHAR(20),
    FOREIGN KEY (id_client) REFERENCES clients(id_client),
    FOREIGN KEY (id_flight) REFERENCES flights(id_flight)
);
