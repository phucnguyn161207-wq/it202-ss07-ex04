-- 1. KHÁM NGHIỆM TỬ THI: LOGIC TOÁN HỌC (BOOLEAN LOGIC) VỀ NULL
-- Trong SQL, NULL không phải là một giá trị, nó đại diện cho trạng thái "Chưa xác định" (Unknown).
-- Khi thực hiện so sánh id NOT IN (1, 2, NULL), MySQL sẽ phân tách logic thành:
-- id != 1 AND id != 2 AND id != NULL.
-- Theo quy tắc Boolean Logic, bất kỳ phép so sánh nào với NULL đều trả về kết quả UNKNOWN.
-- Một biểu thức gồm chuỗi các phép AND chỉ trả về TRUE nếu TẤT CẢ các vế đều TRUE.
-- Vì "id != NULL" trả về UNKNOWN, nên toàn bộ mệnh đề WHERE sẽ trả về UNKNOWN thay vì TRUE.
-- Do đó, MySQL không thể khẳng định chắc chắn dòng dữ liệu đó có thỏa mãn hay không và quyết định loại bỏ toàn bộ, dẫn đến kết quả trả về 0 dòng.


-- 2. GIẢI PHÁP KIẾN TRÚC: VÁ MỆNH ĐỀ TRONG SUBQUERY
-- Để câu lệnh NOT IN có thể "sống sót" qua các đợt rác dữ liệu, ta phải đảm bảo danh sách trả về không bao giờ chứa NULL.
-- Giải pháp: Thêm mệnh đề IS NOT NULL vào ngay trong Subquery để lọc sạch dữ liệu trước khi so sánh.
-- Câu lệnh vá lỗi: WHERE course_id IS NOT NULL


-- 3. THỰC THI: VIẾT LẠI CÂU LỆNH SQL CHỐNG LỖI HOÀN CHỈNH

-- CÁCH 1: Sử dụng NOT IN (Đã được vá lỗi IS NOT NULL)
SELECT * FROM Courses 
WHERE id NOT IN (
    -- Lọc sạch giá trị NULL để tránh làm sụp đổ logic Boolean bên ngoài
    SELECT course_id 
    FROM Enrollments 
    WHERE course_id IS NOT NULL
);

-- CÁCH 2: Sử dụng NOT EXISTS (Giải pháp an toàn tuyệt đối và hiệu năng cao)
-- NOT EXISTS sử dụng logic "kiểm tra sự tồn tại" nên không bị ảnh hưởng bởi giá trị NULL như NOT IN.
SELECT c.*
FROM Courses c
WHERE NOT EXISTS (
    -- Kiểm tra xem có bản ghi nào trong Enrollments khớp với ID khóa học không
    SELECT 1 
    FROM Enrollments e 
    WHERE e.course_id = c.id
);

    