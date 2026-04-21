WHERE (total_amount BETWEEN 2000000 AND 5000000)
   OR (note LIKE '%gấp%' OR user_id IS NULL)
   AND status <> 'CANCELLED'
OFFSET = (Page - 1) * PageSize
if page <= 0 then
    page = 1   // reset về trang đầu tiên
end if
SELECT 
    order_id,
    user_id,
    total_amount,
    status,
    note,
    CASE 
        WHEN total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level
FROM Orders
WHERE total_amount BETWEEN 2000000 AND 5000000
  AND status <> 'CANCELLED'
  AND (note LIKE '%gấp%' OR user_id IS NULL)
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;
