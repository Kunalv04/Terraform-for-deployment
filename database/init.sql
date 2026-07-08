CREATE DATABASE IF NOT EXISTS hotel_bookings_db;
USE hotel_bookings_db;

-- Create hotel_bookings table
CREATE TABLE IF NOT EXISTS hotel_bookings (
  id VARCHAR(36) CHARACTER SET utf8mb4 PRIMARY KEY,
  org_id VARCHAR(36) NOT NULL,
  hotel_id VARCHAR(100) NOT NULL,
  city VARCHAR(100) NOT NULL,
  checkin_date DATE NOT NULL,
  checkout_date DATE NOT NULL,
  amount DECIMAL(12,2) NOT NULL,
  status VARCHAR(50) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create booking_events table
CREATE TABLE IF NOT EXISTS booking_events (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  booking_id VARCHAR(36) CHARACTER SET utf8mb4 NOT NULL,
  event_type VARCHAR(100) NOT NULL,
  payload JSON,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_booking FOREIGN KEY (booking_id) REFERENCES hotel_bookings(id) ON DELETE CASCADE
);
