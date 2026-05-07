SELECT SUM(total_spent)
FROM 
(SELECT student_id, SUM(amount) as total_spent
FROM Payments
GROUP BY student_id
HAVING SUM(amount) > 10000000)
as money_Vip;

-- lỗi kêu là mọi cái bảng dẫn xuất đều phải có alias(bí danh)
-- vậy giờ chúng ta chỉ cần thêm bí danh vào là code chạy mượt mà 
-- phải đặt tên như 1 cái lable vậy á để giúp khi cần mình có thể lấy ra 
-- Nếu không có Alias, bộ tối ưu hóa truy vấn (Query Optimizer) sẽ không thể xây dựng được lộ trình thực thi vì không có định danh để quản lý bảng tạm đó trong bộ nhớ.