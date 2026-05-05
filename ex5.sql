/* 
 * CHIẾN THUẬT: TRUY QUÉT "PHÒNG CHẾT" (DEAD INVENTORY)
 * --------------------------------------------------
 * GIẢI PHÁP: Sử dụng LEFT JOIN để tìm các bản ghi mồ côi.
 * TẠI SAO: Tránh được bẫy NOT IN + NULL và hiệu năng tốt hơn trên tập dữ liệu lớn.
 */

-- [Thực thi]: Lấy danh sách phòng chưa từng được đặt
SELECT 
    R.room_id, 
    R.room_name
FROM 
    Rooms R
-- Kết nối bảng Rooms với Bookings dựa trên room_id
LEFT JOIN 
    Bookings B ON R.room_id = B.room_id
-- Bước quyết định: Chỉ lấy những dòng mà bên bảng Bookings không tìm thấy dữ liệu
WHERE 
    B.room_id IS NULL;

/* 
 * GIẢI THÍCH CHO
 * Câu lệnh này sẽ liệt kê tất cả các phòng có trong danh mục nhưng 
 * không tồn tại bất kỳ một ID tương ứng nào trong lịch sử đặt phòng.
 */