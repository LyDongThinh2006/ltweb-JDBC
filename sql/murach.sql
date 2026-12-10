-- Bước 1: Tạo database (chạy riêng trên database postgres nếu chưa có murach):
-- CREATE DATABASE murach;

-- Bước 2: Kết nối vào database murach (trong pgAdmin chọn Query Tool trên murach, hoặc dùng \c murach trong psql) rồi chạy các lệnh dưới đây:
-- Lưu ý: Dùng tên bảng "users" vì "user" là từ khóa dành riêng (reserved keyword) trong PostgreSQL.

CREATE TABLE IF NOT EXISTS users (
    UserID SERIAL PRIMARY KEY,
    Email VARCHAR(50) NOT NULL UNIQUE,
    FirstName VARCHAR(50),
    LastName VARCHAR(50)
);

INSERT INTO users (Email, FirstName, LastName) VALUES
('jsmith@gmail.com', 'John', 'Smith'),
('andi@murach.com', 'Andrea', 'Steelman'),
('joelmurach@yahoo.com', 'Joel', 'Murach')
ON CONFLICT (Email) DO NOTHING;
