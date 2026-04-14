-- Vấn đề 1 : Sai lệch tiền DECIMAL(18, 2) chỉ có 2 chữ số thập phân. 
-- Khi tính phần trăm chiết khấu hoặc thuế (ví dụ: giảm 12.5%), các số lẻ phía sau bị cắt bỏ sớm, gây sai số tích lũy khi nhân với số lượng lớn.

-- Vấn đề 2 : Lãng phí tài nguyên VARCHAR(255) cho tên sản phẩm ngắn làm tăng kích thước 
-- Index và chiếm dụng bộ nhớ đệm (Buffer Pool) vô ích, khiến máy chủ nhanh đầy RAM. Cột TEXT cũng gây tốn tài nguyên I/O do lưu trữ ngoài bảng.

CREATE TABLE PRODUCTS (
    ID INT PRIMARY KEY, 
    ProductName VARCHAR(100) NOT NULL,  -- Tối ưu độ dài phù hợp với tên sản phẩm thực tế
    Price BIGINT NOT NULL, -- Sử dụng BIGINT để tính toán tiền VNĐ chính xác 100%, không sai số làm tròn
    Description VARCHAR(1000)  -- Thay TEXT bằng VARCHAR có giới hạn để lưu trữ hiệu quả hơn trong bộ nhớ
);