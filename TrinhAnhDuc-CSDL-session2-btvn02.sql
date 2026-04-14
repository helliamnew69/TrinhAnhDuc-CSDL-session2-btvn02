CREATE TABLE customers (
	customerID INT PRIMARY KEY,
    fullName VARCHAR(100),
    email VARCHAR(100),
    age INT
)


-- 1. Cột Email cho phép giá trị NULL

-- Vấn đề: Cột Email được định nghĩa là VARCHAR(100) và cho phép NULL. Điều này dẫn đến việc có nhiều bản ghi không có địa chỉ email, gây lỗi khi hệ thống cố gắng gửi email đến những khách hàng này.
-- Ràng buộc cần thêm: NOT NULL để đảm bảo mọi khách hàng đều phải có email.

-- 2. Cột Age không có ràng buộc kiểm soát giá trị âm

-- Vấn đề: Cột Age được định nghĩa là INT nhưng không có ràng buộc nào ngăn chặn giá trị âm (ví dụ: -5). Điều này dẫn đến dữ liệu không hợp lệ, ảnh hưởng đến logic nghiệp vụ (ví dụ: không thể gửi email chúc mừng sinh nhật cho khách hàng có tuổi âm).
-- Ràng buộc cần thêm: CHECK (Age >= 0) để đảm bảo tuổi phải là số không âm.

-- 1. Thêm ràng buộc NOT NULL cho cột Email
ALTER TABLE CUSTOMERS
MODIFY Email VARCHAR(100) NOT NULL;

-- 2. Thêm ràng buộc CHECK để đảm bảo Age không âm
ALTER TABLE CUSTOMERS
ADD CONSTRAINT CHK_Age_NonNegative CHECK (Age >= 0);
