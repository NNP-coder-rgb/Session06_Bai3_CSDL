-- Ý tưởng:
-- Thường thì lập trình viên sẽ dùng COUNT(*) thì nó sẽ đếm tất cả các phần tử trong bảng
-- Bgio chỉ muộn đếm những đơn có CANCELLED thì chúng ta sẽ chỉ COUNT(status = 'CANCELLED')

SELECT 
    user_id, 
    COUNT(*) AS total_bookings,
    COUNT(CASE WHEN status = 'CANCELLED' THEN 1 ELSE NULL END) AS cancelled_bookings
FROM Bookings
GROUP BY user_id
HAVING 
    total_bookings >= 10 
    AND cancelled_bookings > 5;