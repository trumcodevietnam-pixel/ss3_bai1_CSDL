-- Để giải quyết bài tập, em đã thiết lập Database SieuThi_Management và cấu trúc bảng PRODUCTS. 
-- Nguyên nhân gây ra lỗi "bay màu lợi nhuận" là do lệnh UPDATE ban đầu thiếu điều kiện lọc. 
-- Em đã bổ sung mệnh đề WHERE Category = 'Electronics' để lệnh chỉ thực thi trên các sản phẩm thuộc ngành hàng Điện tử, 
-- đảm bảo dữ liệu các ngành hàng khác (như Food) không bị ảnh hưởng sai lệch. 
-- 1. Tạo Database mới để tránh xung đột dữ liệu
CREATE DATABASE SieuThi_Management;
USE SieuThi_Management;
-- 2. Tạo bảng sản phẩm
CREATE TABLE PRODUCTS (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    OriginalPrice DECIMAL(18, 2)
);

-- 3. Chèn dữ liệu mẫu (Gồm cả Điện tử và Thực phẩm)
INSERT INTO PRODUCTS (ProductID, ProductName, Category, OriginalPrice)
VALUES 
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);

-- 4. ĐOẠN CODE SỬA LỖI (FIXED CODE)
-- Chỉ giảm giá 10% cho đúng ngành hàng Electronics theo yêu cầu Marketing
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';

-- 5. Truy vấn kiểm tra kết quả
-- Bạn sẽ thấy iPhone và Tủ lạnh giảm giá, còn Rau muống và Sữa giữ nguyên giá
SELECT * FROM PRODUCTS;