create database kiemtra;
drop table Reader;
drop table Book; 
drop table Borrow;
use kiemtra;
-- cau 1
create table Reader(	
   reader_id int auto_increment primary key, 
   reader_name varchar(100) not null, 
   phone varchar(15) unique, 
   register_date date DEFAULT ('2024-09-01')
);
create table Book (	
  book_id int primary key, 
  book_title varchar(150) not null, 
  author varchar(100), 
  publish_year int check(publish_year >=1900)
);
create table Borrow(	
  reader_id int , 
  book_id int, 
  borrow_date date DEFAULT ('2024-09-01'), 
  return_date date
);
-- cau 2 
-- 1.	Thêm cột email (VARCHAR(100), UNIQUE) vào bảng Reader
alter table Reader add email VARCHAR(100) UNIQUE;
-- 2.	Sửa kiểu dữ liệu cột author thành VARCHAR(150)
alter table Book modify author varchar(150);
-- 3.	Thêm ràng buộc để return_date lớn hơn hoặc bằng borrow_date
alter table  Borrow  add constraint CHK_date check(return_date >= borrow_date );

-- cau 3
-- 1. Thêm dữ liệu
insert into  Reader(reader_name,phone, register_date, email)
value 
   ('Nguyễn Văn An','0901234567', '2024-09-01', 'an.nguyen@gmail.com'),
   ('Trần Thị Bình', '0912345678', '2024-09-05', 'binh.tran@gmail.com'),
   ('Lê Minh Châu', '0923456789',  '2024-09-10', 'chau.le@gmail.com');

insert into Book (book_id,book_title,author, publish_year)
value 
   ( 101,'Lập trình C căn bản', 'Nguyễn Văn A', 2018),
   ( 102,'Cơ sở dữ liệu', 'Trần Thị B', 2020 ),
   ( 103, 'Lập trình Java', 'Lê Minh C', 2019),
   (104 , 'Hệ quản trị MySQL', 'Phạm Văn D', 2021);
insert into Borrow(reader_id,book_id,borrow_date,return_date)
value 
   (1, 101, '2024-09-15', NULL),
   (2, 102, '2024-09-15', '2024-09-25' ),
   (2, 103, '2024-09-18', NULL);
-- 2. Cập nhật dữ liệu
-- ●	Cập nhật return_date thành 2024-10-01 cho tất cả các lượt mượn có reader_id = 1
update Borrow
set return_date  = '2024-10-01'
where reader_id = 1;
-- ●	Cập nhật năm xuất bản (publish_year) thành 2023 cho các sách có publish_year >= 2021
update Book
set publish_year = 2023 
where publish_year >= 2021;
-- 3. Xóa dữ liệu
delete from  Borrow
where borrow_date < '2024-09-18';
-- 4.Truy vấn dữ liệu
select * from Reader;
select * from Book;
select * from Borrow;
