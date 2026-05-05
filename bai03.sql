-- dữ liệu đầu vào: restaurant_location, min_trust_score
-- logic kiểm tra và chặn bug: bước 1: lấy min_trust_score từ hệ thống, bước 2: đảm bảo giá trị nhận vào là số nguyên dương (int), bước 3: chặn bẫy logic âm bằng cách dùng if(min_trust_score <0), bước 4: sau khi dữ liệu sạch thì thực hiện truy vấn database
-- triển khai sql như sau:
select driver_id,
		driver_name,
        status,
        trust_score,
        distance_km
from
Drivers
WHERE
status = 'AVAILABLE'
AND trust_score >= min_strust_score
order by distance_km asc,
trust_score desc;