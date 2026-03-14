create database managenment;
use managenment;

create table customer(
customer_id varchar(5) not null primary key,
customer_full_name varchar(100) not null,
customer_email varchar(100) unique not null,
customer_phone varchar(15) not null,
customer_address varchar(225) not null);
create table room(
room_id varchar(5) not null primary key,
room_type varchar(100) not null,
room_price decimal(10,2) not null,
room_status varchar(20) not null,
room_area int not null);
create table booking(
booking_id int primary key auto_increment not null,
customer_id varchar(5) not null,
room_id varchar(5) not null ,
check_in_date date not null,
check_out_date date not null,
total_amount decimal(10,2),
foreign key(customer_id) references customer(customer_id),
foreign key(room_id) references room(room_id));
create table payment(
payment_id int primary key not null auto_increment,
booking_id int not null,
payment_method varchar(50) not null,
payment_date dATE,
payment_amount decimal(10,2),
foreign key (booking_id) references booking(booking_id));
insert into customer(customer_id,customer_full_name,customer_email,customer_phone,customer_address) values
('C001','Nguyen Anh Tu','tu.nguyen@example.com','912345678','Hanoi, Vietnam'),
('C002','Tran Thi Mai','mai.tran@example.com','0923456789','Ho Chi Minh, Vietnam'),
('C003','Le Minh Hoang','hoang.le@example.com','0934567890','Danang, Vietnam'),
('C004','Pham Hoang Nam','nam.pham@example.com','0945678901','Hue, Vietnam'),
('C005','Vu Minh Thu','thu.vu@example.com','0956789012','Hai Phong, Vietnam'),
('C006','Nguyen Thi Lan','lan.nguyen@example.com','0967890123','Quang Ninh, Vietnam'),
('C007','Bui Minh Tuan','tuan.bui@example.com','0978901234','Bac Giang, Vietnam'),
('C008','Pham Quang Hieu','hieu.pham@example.com','0989012345','Quang Nam, Vietnam'),
('C009','Le Thi Lan','lan.le@example.com','0990123456','Da Lat, Vietnam'),
('C010','Nguyen Thi Mai','mai.nguyen@example.com','0901234567','Can Tho, Vietnam');
insert into room(room_id,room_type,room_price,room_status,room_area) values
('R001','Single',100.0,'Available',25),
('R002','Double',150.0,'Booked',40),
('R003','Suite',250.0,'Available',60),
('R004','Single',120.0,'Booked',30),
('R005','Double',160.0,'Available',35);
insert into booking(customer_id,room_id,check_in_date,check_out_date,total_amount) values
('C001','R001','2025-03-01','2025-03-05',400.0),
('C002','R002','2025-03-02','2025-03-06',600.0),
('C003','R003','2025-03-03','2025-03-07',1000.0),
('C004','R004','2025-03-04','2025-03-08',480.0),
('C005','R005','2025-03-05','2025-03-09',800.0),
('C006','R001','2025-03-06','2025-03-10',400.0),
('C007','R002','2025-03-07','2025-03-11',600.0),
('C008','R003','2025-03-08','2025-03-12',1000.0),
('C009','R004','2025-03-09','2025-03-1',480.0),
('C010','R005','2025-03-10','2025-03-14',800.0);
insert into payment(booking_id,payment_method,payment_date,payment_amount) values
(1,'Cash','2025-03-05',400.0),
(2,'Credit Card','2025-03-06',600.0),
(3,'Bank Transfer','2025-03-07',1000.0),
(4,'Cash','2025-03-08',480.0),
(5,'Credit Card','2025-03-09',800.0),
(6,'Bank Transfer','2025-03-10',400.0),
(7,'Cash','2025-03-11',600.0),
(8,'Credit Card','2025-03-12',1000.0),
(9,'Bank Transfer','2025-03-13',480.0),
(10,'Cash','2025-03-14',800.0);
-- Cập nhật dữ liệu (8 điểm) Viết câu lệnh UPDATE để cập nhật lại total_amount trong bảng Booking 
update booking b
join room r on b.room_id=r.room_id
set total_amount =room_price*datediff(check_out_date,check_in_date) 
where r.room_status='booked'
and b.check_in_date<curdate();
-- Xóa dữ liệu (6 điểm) Viết câu lệnh DELETE để xóa các thanh toán trong bảng Payment
delete  from  Payment
where payment_method like 'cash'and payment_amount<500;
-- Lấy thông tin khách hàng gồm mã khách hàng, họ tên, email, số điện thoại và địa chỉ được sắp xếp theo họ tên khách hàng tăng dần.
select * from customer 
order by customer_full_name asc;
-- ) Lấy thông tin các phòng khách sạn gồm mã phòng, loại phòng, giá phòng và diện tích phòng, sắp xếp theo giá phòng giảm dần.
select room_id,room_type,room_price,room_area from room
order by room_price desc;
-- 7. (3 điểm) Lấy thông tin khách hàng và phòng khách sạn đã đặt, gồm mã khách hàng, họ tên khách hàng, mã phòng, ngày nhận phòng và ngày trả phòng.
select c.customer_id, c.customer_full_name,
b.room_id,b.check_in_date,b.check_in_date,b.check_out_date from booking b
join customer c on b.customer_id=c.customer_id;
-- 8. 3 điểm) Lấy danh sách khách hàng và tổng tiền đã thanh toán khi đặt phòng, gồm mã khách hàng, họ tên khách hàng, phương thức thanh toán và số tiền thanh toán, sắp xếp theo số tiền thanh toán giảm dần.
select  c.customer_id, c.customer_full_name,p.payment_method,p.payment_amount
from payment p
join booking b on p.booking_id=b.booking_id
join customer c on b.customer_id=c.customer_id
order by p.payment_amount desc;
-- 9. (3 điểm) Lấy thông tin khách hàng từ vị trí thứ 2 đến thứ 4 trong bảng Customer được sắp xếp theo tên khách hàng.
select * from customer order by customer_full_name limit 1,3;
-- 10. (5 điểm) Lấy danh sách khách hàng đã đặt ít nhất 2 phòng và có tổng số tiền thanh toán trên 1000, gồm mã khách hàng, họ tên khách hàng và số lượng phòng đã đặt.
select c.customer_id,
c.customer_full_name,
count(b.booking_id) as total_rooms
from booking b
join customer c on b.customer_id=b.customer_id
join payment p on b.booking_id=p.booking_id
group by c.customer_id,c.customer_full_name
having count(b.booking_id)>=2
and sum(p.payment_amount)>1000;
-- 11. (5 điểm) Lấy danh sách các phòng có tổng số tiền thanh toán dưới 1000 và có ít nhất 3 khách hàng đặt, gồm mã phòng, loại phòng, giá phòng và tổng số tiền thanh toán.
select r.room_id,
r.room_type,
r.room_price,
sum(p.payment_amount) as total_payment
from room r join booking b on r.room_id=b.room_id
join payment p on b.booking_id=p.booking_id
group by r.room_id, r.room_type,r.room_price
having sum(p.payment_amount)<1000
and count(distinct b.customer_id)>=3;
-- 12. (5 điểm) Lấy danh sách các khách hàng có tổng số tiền thanh toán lớn hơn 1000, gồm mã khách hàng, họ tên khách hàng, mã phòng, tổng số tiền thanh toán.
select c.customer_id,
c.customer_full_name,
b.room_id,
sum(p.payment_amount) as total_payment
from customer c join booking b on c.customer_id=b.customer_id
join payment p on b.booking_id=p.booking_id
group by c.customer_id,c.customer_full_name,b.room_id
having sum(p.payment_amount)>1000;
-- 13. (6 điểm) Lấy danh sách các khách hàng Mmã KH, Họ tên, Email, SĐT) có họ tên chứa chữ "Minh" hoặc địa chỉ (address) ở "Hanoi". Sắp xếp kết quả theo họ tên tăng dần.
select customer_id,customer_full_name,customer_email,customer_phone
from customer
where customer_full_name like '%minh%' or customer_address ='Hanoi'
order by customer_full_name asc;
-- 14. (4 điểm)  Lấy danh sách tất cả các phòng (Mã phòng, Loại phòng, Giá), sắp xếp theo giá phòng giảm dần. Hiển thị 5 phòng tiếp theo sau 5 phòng đầu tiên (tức là lấy kết quả của trang thứ 2, biết mỗi trang có 5 phòng).
select room_id,
room_type,
room_price from room
order by  room_price desc
limit 5,5;
-- 15. (5 điểm) Hãy tạo một view để lấy thông tin các phòng và khách hàng đã đặt, với điều kiện ngày nhận phòng nhỏ hơn ngày 2025-03-10. Cần hiển thị các thông tin sau: Mã phòng, Loại phòng, Mã khách hàng, họ tên khách hàng
create view view_booking_before_0310 as
select r.room_id, r.room_type, c.customer_id,c.customer_full_name
from booking b
join room r on b.room_id=r.room_id
join customer c on c.customer_id=b.customer_id
where b.check_in_date<'2025-03-10';
-- 16. (5 điểm) Hãy tạo một view để lấy thông tin khách hàng và phòng đã đặt, với điều kiện diện tích phòng lớn hơn 30 m². Cần hiển thị các thông tin sau: Mã khách hàng, Họ tên khách hàng, Mã phòng, Diện tích phòng
create view view_large_room_booking as
select c.customer_id,c.customer_full_name,r.room_id,r.room_area
from booking b
join customer c on b.customer_id=c.customer_id
join room r on b.room_id=r.room_id
where r.room_area>30;
-- 17 (5 điểm) Hãy tạo một trigger check_insert_booking để kiểm tra dữ liệu mối khi chèn vào bảng Booking. Kiểm tra nếu ngày đặt phòng mà sau ngày trả phòng thì thông báo lỗi với nội dung “Ngày đặt phòng không thể sau ngày trả phòng được !” và hủy thao tác chèn dữ liệu vào bảng.--
delimiter //
create trigger check_insert_booking
before insert on booking 
for each row
begin 
if new.check_in_date>new.check_out_date then signal sqlstate '45000'
set message_text= 'Ngày đặt phòng không thể sau ngày trả phòng được !';
end if;
end //
delimiter ;
-- 18 nHãy tạo một trigger có tên là update_room_status_on_booking để tự động cập nhật trạng thái phòng thành "Booked" khi một phòng được đặt (khi có bản ghi được INSERT vào bảng Booking).
delimiter //
create trigger update_room_status_on_booking
after insert on booking 
for each row
begin 
update room
set room_status ='booked'
where room_id= new.room_id;
end //
delimiter ;
-- PHẦN 5: Tạo Store Procedure
-- 19 Viết store procedure có tên add_customer để thêm mới một khách hàng với đầy đủ các thông tin cần thiết.
delimiter //
create procedure add_customer ( p_id varchar(5),
p_name varchar(100),
p_email varchar(100),
p_phone varchar(15),
p_address varchar(255))
begin 
insert into customer values( p_id ,p_name ,p_email ,p_phone ,p_address);
end //
delimiter ;
-- 20. (5 điểm) Hãy tạo một Stored Procedure  có tên là add_payment để thực hiện việc thêm một thanh toán mới cho một lần đặt phòng.
delimiter //
create procedure add_payment(p_booking_id int ,p_payment_method varchar(50) ,p_payment_date dATE,p_payment_amount decimal(10,2))
begin
insert into payment(booking_id,payment_method,payment_date,payment_amount) values
(p_booking_id,p_payment_method,P-payment_date,p_payment_amount);
end //
delimiter ;
