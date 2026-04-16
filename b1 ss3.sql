-- Bài 2
-- Phân tích
-- Lệnh UPDATE không có mệnh đề WHERE sẽ cập nhật TẤT CẢ các hàng trong bảng
-- Đây là lỗi kinh điển: thiếu WHERE Category = 'Electronics' khiến toàn bộ
-- 10.000 mặt hàng (cả rau, sữa, tivi...) đều bị giảm giá 10% thay vì chỉ Điện tử
-- "Con dao hai lưỡi": UPDATE không WHERE = không có giới hạn phạm vi tác động,
-- một dòng lệnh có thể xóa/sửa toàn bộ dữ liệu mà không có cảnh báo

UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';