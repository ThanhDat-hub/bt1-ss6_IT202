-- =========================================
-- Module: Biểu đồ Doanh thu theo Thành phố
-- Mục tiêu: Tính tổng doanh thu theo từng city
-- Fix bug: Không dùng SUM trong WHERE -> chuyển sang HAVING
-- =========================================

-- Sử dụng database (nếu có)
-- USE your_database_name;

-- =========================================
-- Query chính
-- =========================================
SELECT 
    city, 
    SUM(total_price) AS revenue
FROM 
    Bookings
WHERE 
    status = 'COMPLETED'   -- Chỉ lấy đơn đã hoàn thành
GROUP BY 
    city                   -- Gom nhóm theo thành phố
HAVING 
    SUM(total_price) > 0;  -- Lọc doanh thu > 0 (dùng HAVING, không dùng WHERE)

-- =========================================
-- Giải thích:
-- WHERE  -> lọc từng dòng trước khi GROUP
-- GROUP  -> gom nhóm dữ liệu
-- HAVING -> lọc sau khi đã tính SUM
-- =========================================