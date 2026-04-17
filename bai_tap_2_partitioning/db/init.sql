-- =========================================
-- RESET DATABASE (Fix lỗi đã tồn tại)
-- =========================================
IF DB_ID('PartitionDemoDB') IS NOT NULL
BEGIN
    ALTER DATABASE PartitionDemoDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE PartitionDemoDB;
END
GO

CREATE DATABASE PartitionDemoDB;
GO

USE PartitionDemoDB;
GO

-- =======================================================
-- 1. HORIZONTAL PARTITIONING (Nam / Nữ)
-- =======================================================

CREATE TABLE table_user_01 (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    gender VARCHAR(10) CHECK (gender = 'MALE')
);
GO

CREATE TABLE table_user_02 (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    gender VARCHAR(10) CHECK (gender = 'FEMALE')
);
GO

-- =======================================================
-- 2. VERTICAL PARTITIONING (Core / Profile)
-- =======================================================

CREATE TABLE table_user_core (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL
);
GO

CREATE TABLE table_user_profile (
    user_id BIGINT PRIMARY KEY,
    bio TEXT,
    avatar_base64 VARCHAR(MAX),
    FOREIGN KEY (user_id) REFERENCES table_user_core(id)
);
GO

-- =======================================================
-- 3. FUNCTIONAL PARTITIONING (Schema)
-- =======================================================

-- Demo phân rã chức năng bằng Schema (hoặc bạn có thể tạo DB riêng rẽ hẳn)
GO
CREATE SCHEMA [Order];
GO

CREATE TABLE Orders.OrderDetails (
    order_id INT PRIMARY KEY,
    user_id BIGINT,
    total DECIMAL(10, 2),
    status VARCHAR(20)
);
GO