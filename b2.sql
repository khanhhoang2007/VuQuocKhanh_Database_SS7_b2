-- kiến trúc dữ liệu
-- derived table là bảng tạm được tạo từ subquery trong mệnh đề from.
-- mysql coi nó như một bảng thật nên bắt buộc phải có tên (alias) để:
-- tham chiếu trong truy vấn ngoài
-- tránh mơ hồ khi join / xử lý
-- tuân theo chuẩn sql (mọi bảng trong from đều phải có định danh)

-- sửa code
select sum(total_spent)
from (
    select student_id, sum(amount) as total_spent
    from payments
    group by student_id
    having sum(amount) > 10000000
) as vip_students;

-- kết luận
-- subquery trong from luôn phải có alias vì nó được xem như một bảng tạm.
-- thiếu alias thì mysql không biết gọi bảng đó là gì nên báo lỗi.
-- quy tắc cần nhớ: cứ có subquery trong from là phải đặt tên, kể cả khi không dùng lại.