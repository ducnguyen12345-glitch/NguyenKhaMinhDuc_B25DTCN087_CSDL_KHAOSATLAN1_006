create database homestay_management;
use homestay_management;

-- tạo 4 bảng Properties, Guests, Bookings, Services
create table Properties(
	property_id varchar(5) primary key,
    property_name varchar(100) not null unique,
    location varchar(100) not null,
    price_per_night decimal(10,2) not null,
    status varchar(20) not null check(status in ('Available', 'Booked', 'Maintenance'))
);    

create table Guests (
	guest_id varchar(5) primary key,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(15) not null,
    guest_type varchar(50) not null check(guest_type in ('Regular', 'VIP', 'Member'))
);

create table Bookings (
	booking_id int primary key auto_increment,
    property_id varchar(5) not null,
    guest_id varchar(5),
    check_in_date date not null ,
    check_out_date date not null,
    total_price decimal(10,2),
    foreign key(property_id) references Properties(property_id) ,
    foreign key(guest_id) references Guests(guest_id) on delete cascade,
    unique(property_id, guest_id),
    unique(property_id, check_in_date)
);

create table Services (
	service_id int primary key auto_increment,
    booking_id int not null,
    service_name varchar(100) not null, 
    service_fee decimal(10,2) not null,
    service_date date not null,
    foreign key(booking_id) references Bookings(booking_id)
);

insert into Properties(property_id, property_name, location, price_per_night, status)
values	('P01', 'Sunrise Villa', 'Đà Lạt', 2000000.00, 'Available'),
		('P02', 'Ocean View Apartment', 'Đà Nẵng', 1500000.00, 'Booked'),
        ('P03', 'Green Garden Homestay', 'Hà Nội', 800000.00, 'Available'),
        ('P04', 'Mountain Retreat', 'Sa Pa', 1200000.00, 'Booked'),
        ('P05', 'City Central Studio', 'TP HCM', 1000000.00, 'Maintenance');

insert into Guests(guest_id, full_name, email, phone, guest_type)
values 	('G01', 'Nguyễn Văn Nam', 'nam.nv@gmail.com', '0912345678', 'VIP'),
		('G02', 'Trần Thị Lan', 'lan.tt@gmail.com', '0987654321', 'Regular'),
        ('G03', 'Lê Minh Quang', 'quang.lm@gmail.com', '0978123456', 'Member'),
        ('G04', 'Phạm Bảo Châu', 'chau.pb@gmail.com', '0909876543', 'Regular'),
        ('G05', 'Hoàng Anh Đức', 'duc.ha@gmail.com', '0911222333', 'VIP');
        
insert into Bookings(booking_id, property_id, guest_id, check_in_date, check_out_date, total_price)
values	(1, 'P01', 'G01', '2025-11-01', '2025-11-05', 8000000.00),
		(2, 'P02', 'G02', '2025-11-10', '2025-11-12', 3000000.00),
        (3, 'P03', 'G03', '2025-11-15', '2025-11-16', 800000.00),
        (4, 'P04', 'G01', '2025-11-20', '2025-11-25', 6000000.00),
        (5, 'P01', 'G04', '2025-12-01', '2025-12-05', 8000000.00),
        (6, 'P02', 'G05', '2025-12-10', '2025-12-15', 7500000.00);
        
insert into Services(service_id, booking_id, service_name, service_fee, service_date)
values	(1, 1, 'Ăn sáng', 200000.00, '2025-11-02'),
		(2, 1, 'Giặt là', 100000.00, '2025-11-03'),
        (3, 2, 'Thuê xe máy', 150000.00, '2025-11-11'),
        (4, 4, 'Ăn sáng', 200000.00, '2025-11-21');
        
-- ---------------------------------------------------------------------------
update Properties
set price_per_night = price_per_night * 1.1
where property_id = 'P01';

update Guests
set guest_type = 'Member'
where guest_id = 'G02';

delete from Services
where service_fee < 150000;

alter table Properties
modify price_per_night decimal(10,2) not null check(price_per_night > 0);

-- 8
alter table Properties
modify status varchar(20) not null default 'Available'; -- thiết lập giá trị mặc định Available

-- 9. Thêm cột rating
alter table Properties
add rating int check(rating between 1 and 5); -- add thêm cột ràng buộc 1 -> 5

-- -----------------------------------------------------------------------------------
-- 10 Liệt kê tất cả các căn hộ có giá mỗi đêm (price_per_night) từ 1,000,000 đến 2,000,000.
select *
from Properties
where price_per_night between 1000000 and 2000000; -- lấy trong khoảng từ 1tr đến 2tr

-- 11 Lấy thông tin full_name, email của những khách hàng có tên chứa ký tự 'n'.
select  full_name, email
from Guests
where full_name like '%n%'; -- có n là lấy không phân biệt đầu hay cuối

-- 12 Hiển thị danh sách các căn hộ gồm property_id, property_name, location, sắp xếp theo price_per_night tăng dần.
select  property_id, property_name, location, price_per_night 
from Properties
order by price_per_night asc; -- sắp xếp giá tăng dần

-- 13 Lấy ra 3 đơn đặt phòng (Bookings) có tổng tiền (total_price) cao nhất.
select *
from Bookings
order by total_price desc -- sắp xếp từ cao đến thấp để hiển thị giá cao nhất
limit 3; -- chỉ lấy đúng 3 giá trị

-- 14 Hiển thị property_name, location từ bảng Properties, bỏ qua căn hộ đầu tiên và lấy 3 căn tiếp theo.
select  property_name, location
from Properties
limit 3 -- giới hạn hiển thị 3 giá trị
offset 3; -- bỏ qua 3 giá trị

-- 15 Cập nhật total_price bằng cách giảm 5% cho tất cả các đơn đặt phòng có check_in_date trước ngày '2025-11-15'.
update Bookings
set total_price = total_price * 0.95 
where check_in_date < '2025-11-15'; -- chỉ lấy trước ngày 2025-11-15

-- 16 Chuyển đổi toàn bộ location trong bảng Properties thành chữ in hoa.
update Properties 
set location = upper(location);  -- hàm in hoa

-- 17 Xóa các khách hàng chưa từng thực hiện bất kỳ đơn đặt phòng nào
delete from Guests
where guest_id not in (
	select guest_id
    from Bookings b
    join Guests g on b.guest_id = g.guest_id
);

-- ------------------------------------------------------------------------------------
-- 18 Hiển thị booking_id, full_name (khách hàng), property_name (căn hộ), check_in_date của các đơn đặt phòng của khách hàng loại 'VIP'.
select b.booking_id, full_name, property_name, b.check_in_date 
from Bookings b 
join Guests g on b.guest_id = g.guest_id
join Properties p on b.property_id = p.property_id
where guest_type = 'VIP'; -- chỉ lấy khách vip

-- 19 Liệt kê tất cả các căn hộ (property_name) và tổng số lần đã được đặt phòng. Hiển thị cả những căn hộ chưa từng được đặt.
select p.property_name, count(*) as 'Số lần đặt phòng'
from  Properties p
left join Bookings b on b.property_id = p.property_id
group by p.property_id; -- nhóm căn hộ

-- 20 Tính tổng doanh thu (total_price) từ việc cho thuê phòng theo từng tỉnh thành (location).
select p.location, sum(b.total_price)
from Bookings b 
join Properties p on b.property_id = p.property_id
group by p.location;

-- 21 Thống kê số lượng khách hàng khác nhau đã từng đặt phòng tại mỗi căn hộ. Chỉ hiển thị những căn hộ có từ 2 khách hàng khác nhau trở lên.
select p.property_name, count(g.guest_id) as 'Số khách hàng khác nhau'
from Bookings b
join Properties p on b.property_id = p.property_id
join Guests g on b.guest_id = g.guest_id
group by p.property_id
having count(g.guest_id) >= 2;

-- 22 Tìm các căn hộ có giá phòng cao hơn mức giá phòng trung bình của tất cả các căn hộ hiện có.
select * 
from Properties 
where price_per_night > (
	select avg(price_per_night)
    from Properties
);

-- 23 Hiển thị tên khách hàng (full_name) đã từng sử dụng dịch vụ "Ăn sáng".
select distinct g.full_name 
from Guests g
join Bookings b on b.guest_id = g.guest_id
join Services s on s.booking_id = b.booking_id
where service_name = 'Ăn sáng';

-- 24 


-- 25 Tính tổng số tiền mà khách hàng phải trả cho mỗi đơn đặt phòng bao gồm: total_price + Tổng phí dịch vụ của đơn đó.
 
