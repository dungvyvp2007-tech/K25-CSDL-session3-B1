-- Thiếu mệnh đề Where dẫn đến hệ quản trị cơ sở dữ liệu sẽ cập nhật tất cả các mặt hàng thay vì chỉ 1 loại hàng cụ thể
-- Tính máy móc: Database không có khả năng tự hiểu ngữ cảnh hay ý định của con người. Nó chỉ thực hiện chính xác những gì được viết. Thiếu WHERE đồng nghĩa với việc bạn ra lệnh: "Hãy cập nhật toàn bộ kho hàng".
-- Tốc độ xử lý: Điểm nguy hiểm là lệnh này chạy cực nhanh. Chỉ mất vài giây để 10.000 mặt hàng bị thay đổi giá, khiến con người không kịp can thiệp thủ công khi nhận ra sai lầm.

create table products(
	productID int primary key,
    productName varchar(100) not null,
    category varchar(50) not null,
    originalPrice decimal(19,4)
);

insert into products
values
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);

update products
set originalPrice = originalPrice * 0.9 
where category = 'Electronics';

SET SQL_SAFE_UPDATES = 0;
