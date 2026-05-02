-- Database Setup for KHAPHS Spa & Beauty Salon
-- Run this script in MySQL to create the database and tables

-- Create database if it doesn't exist
CREATE DATABASE IF NOT EXISTS khaphs_spa CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Use the database
USE khaphs_spa;

-- Create appointments table
CREATE TABLE IF NOT EXISTS appointments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    service VARCHAR(100) NOT NULL,
    appointment_date DATETIME NOT NULL,
    status ENUM('pending', 'confirmed', 'cancelled', 'completed') DEFAULT 'pending',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    -- Add indexes for better performance
    INDEX idx_appointment_date (appointment_date),
    INDEX idx_status (status),
    INDEX idx_phone (phone)
);

-- Create services table (optional, for managing services)
CREATE TABLE IF NOT EXISTS services (
    id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    duration_minutes INT DEFAULT 60,
    price DECIMAL(10, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert default services
INSERT INTO services (service_name, description, duration_minutes, price) VALUES
('Hair Styling', 'Professional hair cuts, coloring, and styling by expert stylists', 60, 50.00),
('Facial & Skin Care', 'Rejuvenating facials and advanced skin treatments', 45, 75.00),
('Body Massage', 'Therapeutic massages for ultimate relaxation', 60, 80.00),
('Bridal Makeup', 'Exquisite makeup services for your special day', 120, 150.00),
('Manicure/Pedicure', 'Luxurious nail care and grooming services', 45, 40.00);

-- Create staff table (optional, for managing staff)
CREATE TABLE IF NOT EXISTS staff (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    specialization VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample staff
INSERT INTO staff (name, email, phone, specialization) VALUES
('Sarah Johnson', 'sarah@khaphs.com', '555-0101', 'Hair Styling'),
('Emily Chen', 'emily@khaphs.com', '555-0102', 'Facial & Skin Care'),
('Michael Davis', 'michael@khaphs.com', '555-0103', 'Body Massage'),
('Lisa Thompson', 'lisa@khaphs.com', '555-0104', 'Bridal Makeup'),
('Anna Wilson', 'anna@khaphs.com', '555-0105', 'Manicure/Pedicure');

-- Create contact_messages table (optional, for contact form submissions)
CREATE TABLE IF NOT EXISTS contact_messages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    message TEXT NOT NULL,
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create view for today's appointments
CREATE VIEW todays_appointments AS
SELECT 
    id,
    name,
    phone,
    service,
    appointment_date,
    status,
    notes
FROM appointments 
WHERE DATE(appointment_date) = CURDATE()
ORDER BY appointment_date;

-- Create view for upcoming appointments
CREATE VIEW upcoming_appointments AS
SELECT 
    id,
    name,
    phone,
    service,
    appointment_date,
    status,
    notes
FROM appointments 
WHERE appointment_date > NOW() AND status != 'cancelled'
ORDER BY appointment_date;

-- Create trigger for updating updated_at timestamp
DELIMITER //
CREATE TRIGGER appointments_before_update 
BEFORE UPDATE ON appointments
FOR EACH ROW
BEGIN
    SET NEW.updated_at = CURRENT_TIMESTAMP;
END//
DELIMITER ;

-- Create stored procedure for checking availability
DELIMITER //
CREATE PROCEDURE CheckTimeSlotAvailability(IN target_date DATETIME, OUT slot_count INT)
BEGIN
    SELECT COUNT(*) INTO slot_count
    FROM appointments 
    WHERE appointment_date = target_date 
    AND status != 'cancelled';
END//
DELIMITER ;

-- Create stored procedure for getting daily appointments
DELIMITER //
CREATE PROCEDURE GetDailyAppointments(IN target_date DATE)
BEGIN
    SELECT 
        id,
        name,
        phone,
        service,
        TIME(appointment_date) as appointment_time,
        status,
        notes
    FROM appointments 
    WHERE DATE(appointment_date) = target_date
    ORDER BY appointment_date;
END//
DELIMITER ;

-- Grant permissions (adjust username and password as needed)
-- GRANT SELECT, INSERT, UPDATE, DELETE ON khaphs_spa.* TO 'khaphs_user'@'localhost' IDENTIFIED BY 'your_password';
-- FLUSH PRIVILEGES;

-- Sample queries for testing:

-- 1. Get all appointments for today:
-- SELECT * FROM todays_appointments;

-- 2. Get upcoming appointments:
-- SELECT * FROM upcoming_appointments LIMIT 10;

-- 3. Check availability for a specific time slot:
-- CALL CheckTimeSlotAvailability('2024-12-25 14:00:00', @count);
-- SELECT @count as available_slots;

-- 4. Get appointments for a specific date:
-- CALL GetDailyAppointments('2024-12-25');

-- 5. Get appointment statistics:
-- SELECT 
--     COUNT(*) as total_appointments,
--     SUM(CASE WHEN status = 'pending' THEN 1 ELSE 0 END) as pending,
--     SUM(CASE WHEN status = 'confirmed' THEN 1 ELSE 0 END) as confirmed,
--     SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) as completed,
--     SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) as cancelled
-- FROM appointments
-- WHERE MONTH(appointment_date) = MONTH(CURRENT_DATE)
-- AND YEAR(appointment_date) = YEAR(CURRENT_DATE);
