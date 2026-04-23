-- Cơ chế dừng sớm của EXISTS:
-- Ngay sau khi tìm thấy 1 dòng tohar mãn điều kiện, nó sẽ dừng ngay lập tức và trả về TRUE, Không đọc thêm dữ liệu phía sau
-- B là người chiến thắng về mặt hiệu năng vì: 
-- Không cần quét toàn bộ dữ liệu 
-- Không cần gom kết quả lại 
-- Chỉ cần tìm thấy là dừng

SELECT *
FROM Students s
WHERE NOT EXISTS (
	SELECT 1
    FROM Payments p
    WHERE s.studentId = p.studentId AND p.payment_date > '2024-01-01' AND p.payment_date < '2025-01-01'
);