-- Lí do hệ thống bị sập:
-- Bản chất toán học của toán tử = trong SQL là toán tử so sánh bằng giữa một giá trị đơn lẻ với một giá trị khác.

-- Để sửa lỗi này chúng ta sử dụng toán tử IN
SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price 
    FROM Courses 
    WHERE instructor_id = 5
);