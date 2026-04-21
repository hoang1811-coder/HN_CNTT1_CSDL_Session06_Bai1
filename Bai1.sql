-- Lỗi xảy ra do sử dụng hàm tổng hợp SUM() trong mệnh đề WHERE.
-- Thứ tự thực thi SQL:
-- FROM → WHERE → GROUP BY → HAVING → SELECT
-- WHERE chạy trước GROUP BY
-- SUM() chỉ có sau khi GROUP BY
-- => WHERE không thể dùng SUM() → gây lỗi cú pháp

-- sửa code

SELECT city, SUM(revenue) AS total_revenue
FROM orders
GROUP BY city
HAVING SUM(revenue) > 0;


