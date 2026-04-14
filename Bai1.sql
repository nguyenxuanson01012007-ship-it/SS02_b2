-- Vấn đề 1 : Sai lệch tiền DECIMAL(18, 2) chỉ có 2 chữ số thập phân. 
-- Khi tính phần trăm chiết khấu hoặc thuế (ví dụ: giảm 12.5%), các số lẻ phía sau bị cắt bỏ sớm, gây sai số tích lũy khi nhân với số lượng lớn.

-- Vấn đề 2 : Lãng phí tài nguyên VARCHAR(255) cho tên sản phẩm ngắn làm tăng kích thước 
-- Index và chiếm dụng bộ nhớ đệm (Buffer Pool) vô ích, khiến máy chủ nhanh đầy RAM. Cột TEXT cũng gây tốn tài nguyên I/O do lưu trữ ngoài bảng.

CREATE TABLE PRODUCTS (
    ID INT PRIMARY KEY, 
    ProductName VARCHAR(100) NOT NULL,  
    Price BIGINT NOT NULL, 
    Description VARCHAR(1000)
);
