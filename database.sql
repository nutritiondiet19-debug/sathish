-- ============================================================
-- Digital Queue Token System - Database Schema
-- Bank Queue Management System
-- ============================================================

CREATE DATABASE IF NOT EXISTS `bank_queue` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `bank_queue`;

-- ------------------------------------------------------------
-- Table: users
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `users` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `email` VARCHAR(150) NOT NULL UNIQUE,
  `password` VARCHAR(255) NOT NULL,
  `role` ENUM('admin','staff') NOT NULL DEFAULT 'staff',
  `counter_id` INT UNSIGNED DEFAULT NULL,
  `status` ENUM('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- Table: services
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `services` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `prefix` VARCHAR(5) NOT NULL DEFAULT 'A',
  `icon` VARCHAR(50) NOT NULL DEFAULT 'bi-bank',
  `description` VARCHAR(255) DEFAULT NULL,
  `status` ENUM('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- Table: counters
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `counters` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `service_id` INT UNSIGNED DEFAULT NULL,
  `status` ENUM('open','closed') NOT NULL DEFAULT 'open',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- Table: tokens
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `tokens` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `token_number` VARCHAR(20) NOT NULL,
  `service_id` INT UNSIGNED NOT NULL,
  `counter_id` INT UNSIGNED DEFAULT NULL,
  `priority` ENUM('normal','vip','senior') NOT NULL DEFAULT 'normal',
  `status` ENUM('waiting','called','completed','skipped','reset') NOT NULL DEFAULT 'waiting',
  `customer_name` VARCHAR(100) DEFAULT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `called_at` TIMESTAMP NULL DEFAULT NULL,
  `completed_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  INDEX `idx_status` (`status`),
  INDEX `idx_service_id` (`service_id`),
  INDEX `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- Seed Data
-- ------------------------------------------------------------

-- Default Admin (password: admin123)
INSERT INTO `users` (`name`, `email`, `password`, `role`) VALUES
  ('System Admin', 'admin@bank.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin');

-- Default Services
INSERT INTO `services` (`name`, `prefix`, `icon`, `description`) VALUES
  ('Account Opening',    'A', 'bi-person-plus-fill',    'Open new bank account'),
  ('Cash Deposit',       'B', 'bi-cash-stack',          'Deposit cash to account'),
  ('Cash Withdrawal',    'C', 'bi-cash',                'Withdraw cash from account'),
  ('Loan Inquiry',       'D', 'bi-briefcase-fill',      'Inquire about loan products'),
  ('Card Services',      'E', 'bi-credit-card-fill',    'Credit/debit card services'),
  ('Money Transfer',     'F', 'bi-arrow-left-right',    'Fund transfer & NEFT/RTGS'),
  ('Customer Support',   'G', 'bi-headset',             'General inquiries & complaints');

-- Default Counters
INSERT INTO `counters` (`name`, `service_id`, `status`) VALUES
  ('Counter 1', 1, 'open'),
  ('Counter 2', 2, 'open'),
  ('Counter 3', 3, 'open'),
  ('Counter 4', 4, 'open'),
  ('Counter 5', 5, 'open');

-- Default Staff Users (password: staff123)
INSERT INTO `users` (`name`, `email`, `password`, `role`, `counter_id`) VALUES
  ('Staff Officer 1', 'staff1@bank.com', '$2y$10$TKh8H1.PfunDgTLkrHqUROHq5Yl7oC5UVj85JVwNPBZEoKI2RdnWi', 'staff', 1),
  ('Staff Officer 2', 'staff2@bank.com', '$2y$10$TKh8H1.PfunDgTLkrHqUROHq5Yl7oC5UVj85JVwNPBZEoKI2RdnWi', 'staff', 2),
  ('Staff Officer 3', 'staff3@bank.com', '$2y$10$TKh8H1.PfunDgTLkrHqUROHq5Yl7oC5UVj85JVwNPBZEoKI2RdnWi', 'staff', 3);
