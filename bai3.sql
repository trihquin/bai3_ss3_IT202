create database customer;
use customer;

CREATE TABLE CUSTOMERS(
	CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE,
    StatusCustomer VARCHAR(20),
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);

INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, StatusCustomer) VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'),
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'),
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active');

SELECT FullName, Email
FROM CUSTOMERS
WHERE Email IS NOT NULL && StatusCustomer = 'Active' && LastPurchaseDate < DATE_SUB('2026-04-01', INTERVAL 6 MONTH)

-- không sử dụng được select * ở trong trường hợp này vì khi sử dụng nó thì sẽ lấy hết tất cả những thông tin của người dùng bao gồm những tài khoản bị khóa và để email trống mặc dù đề bài chỉ cần lấy ra tên và email của người dùng thôi.
-- ở dòng WHERE kiểm tra lấy những thông tin của người dùng có email kh trống, trạng thái phải còn hoạt động, và đã không mua hàng hơn 6 tháng.