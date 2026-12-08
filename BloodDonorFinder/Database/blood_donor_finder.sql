CREATE DATABASE IF NOT EXISTS blood_donor_finder CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE blood_donor_finder;

CREATE TABLE IF NOT EXISTS users (
 id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(150) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL,
 role ENUM('Admin','Donor','Requester') NOT NULL DEFAULT 'Requester',
 phone VARCHAR(30) NOT NULL,
 city VARCHAR(100) NOT NULL,
 is_active TINYINT(1) NOT NULL DEFAULT 1,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 INDEX ix_users_city(city), INDEX ix_users_role(role)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS donors (
 user_id INT NOT NULL PRIMARY KEY,
 blood_group ENUM('A+','A-','B+','B-','AB+','AB-','O+','O-') NOT NULL,
 available TINYINT(1) NOT NULL DEFAULT 1,
 last_donation DATE NULL,
 CONSTRAINT fk_donors_user FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE,
 INDEX ix_donors_search(blood_group,available)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS hospitals (
 id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(150) NOT NULL,
 city VARCHAR(100) NOT NULL,
 phone VARCHAR(30) NULL,
 address VARCHAR(255) NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 INDEX ix_hospitals_city(city)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS blood_requests (
 id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
 requester_id INT NOT NULL,
 donor_id INT NOT NULL,
 blood_group ENUM('A+','A-','B+','B-','AB+','AB-','O+','O-') NOT NULL,
 hospital VARCHAR(150) NOT NULL,
 city VARCHAR(100) NOT NULL,
 contact_phone VARCHAR(30) NOT NULL,
 needed_on DATE NOT NULL,
 notes TEXT NULL,
 status ENUM('Pending','Accepted','Declined','Completed','Cancelled') NOT NULL DEFAULT 'Pending',
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_requests_requester FOREIGN KEY(requester_id) REFERENCES users(id),
 CONSTRAINT fk_requests_donor FOREIGN KEY(donor_id) REFERENCES donors(user_id),
 INDEX ix_requests_status(status), INDEX ix_requests_donor(donor_id), INDEX ix_requests_requester(requester_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS donations (
 id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
 donor_id INT NOT NULL,
 hospital VARCHAR(150) NOT NULL,
 donated_on DATE NOT NULL,
 units TINYINT UNSIGNED NOT NULL DEFAULT 1,
 notes VARCHAR(500) NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_donations_donor FOREIGN KEY(donor_id) REFERENCES donors(user_id),
 INDEX ix_donations_date(donated_on)
) ENGINE=InnoDB;

-- Register a normal account, then grant administrator access:
-- UPDATE users SET role='Admin' WHERE email='your-admin@example.com';
