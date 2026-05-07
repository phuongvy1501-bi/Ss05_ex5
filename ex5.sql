/* * CHIẾN DỊCH: GỬI EMAIL CHÚC MỪNG SINH NHẬT THEO PHÂN HẠNG
 * -------------------------------------------------------
 * GIẢI PHÁP: Sử dụng CASE WHEN để phân lớp khách hàng dựa trên total_orders.
 * CHIẾN THUẬT: Xử lý triệt để dữ liệu NULL ngay từ dòng đầu tiên.
 */

SELECT 
    full_name AS Ten_Khách_Hàng,
    CASE 
        -- Bước 1: Xử lý bẫy NULL (Khách mới đăng ký, chưa có đơn)
        WHEN total_orders IS NULL THEN 'Bạc'
        
        -- Bước 2: Phân hạng Kim Cương (Ưu tiên kiểm tra con số cao nhất)
        WHEN total_orders > 500 THEN 'Kim Cương'
        
        -- Bước 3: Phân hạng Vàng (Khoảng từ 100 đến 500)
        WHEN total_orders >= 100 AND total_orders <= 500 THEN 'Vàng'
        
        -- Bước 4: Các trường hợp còn lại (Dưới 100 đơn)
        ELSE 'Bạc'
    END AS Xep_Hang
FROM 
    Users;

/* * GHI CHÚ CHO MARKETING:
 * - Báo cáo này đã bao gồm cả các khách hàng mới đăng ký (0 đơn hoặc NULL).
 * - Cột Xep_Hang có thể dùng trực tiếp để cá nhân hóa nội dung Email tri ân.
 */