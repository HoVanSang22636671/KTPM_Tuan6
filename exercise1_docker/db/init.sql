-- Tạo bảng users
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Thêm dữ liệu mẫu vào bảng
INSERT INTO users (name, email) VALUES 
('Nguyen Van A', 'nguyenvana@gmail.com'),
('Tran Thi B', 'tranthib@gmail.com');
