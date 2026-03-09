create database quan_ly_cua_hang;
use quan_ly_cua_hang;
create table khach_hang (
	ma_khach_hang varchar(5) primary key,
    ho_va_ten_lot varchar(50),
    ten varchar(50),
    dia_chi varchar(225),
    email varchar(50),
    dien_thoai varchar(13)
);
create table san_pham(
    ma_san_pham int auto_increment primary key,
    ten_sp varchar(50),
    mo_ta varchar(225),
    so_luong int check (so_luong >= 0),
    don_gia decimal(15,2) check (don_gia >= 0)
);

create table hoa_don(
    ma_hoa_don int auto_increment primary key,
    ngay_mua_hang date,
    ma_khach_hang varchar(5),
    trang_thai varchar(30),
    foreign key (ma_khach_hang)
		 references khach_hang(ma_khach_hang)
);

create table hoa_don_chi_tiet(
     ma_hoa_don_chi_tiet int auto_increment primary key,
     ma_hoa_don int,
     ma_san_pham int,
     so_luong int,
     foreign key(ma_hoa_don)
          references hoa_don(ma_hoa_don),
     foreign key(ma_san_pham)
          references san_pham(ma_san_pham)
); 

insert into khach_hang values
('KH001','Nguyen Van','An','Dong Nai','an@gmail.com','0901111111'),
('KH002','Tran Thi','Binh','TP HCM','binh@gmail.com','0902222222'),
('KH003','Le Van','Cuong','Ha Noi','cuong@gmail.com','0903333333'),
('KH004','Pham Thi','Dao','Da Nang','dao@gmail.com','0904444444'),
('KH005','Hoang Van','Em','Can Tho','em@gmail.com','0905555555');

insert into san_pham (ten_sp, mo_ta, so_luong, don_gia) values
('Laptop Dell','Laptop van phong',10,15000000),
('Chuot Logitech','Chuot may tinh',50,300000),
('Ban phim co','Ban phim gaming',20,1200000),
('Man hinh Samsung','Man hinh 24 inch',15,4000000),
('Tai nghe Sony','Tai nghe gaming',30,900000);

insert into hoa_don (ngay_mua_hang, ma_khach_hang, trang_thai) values
('2026-2-01','KH001','chua thanh toan'),
('2026-2-05','KH002','da thanh toan'),
('2026-2-10','KH003','chua thanh toan'),
('2026-2-15','KH004','da thanh toan'),
('2026-2-20','KH005','chua thanh toan');

insert into hoa_don_chi_tiet (ma_hoa_don, ma_san_pham, so_luong) values
(1,1,1),
(1,2,2),
(1,3,1),
(1,4,1),
(1,5,1),
(2,2,3),
(3,3,2),
(4,1,1),
(5,4,2);

select count(*) as so_luong_khach_hang
from khach_hang;

select max(don_gia) as don_gia_lon_nhat
from san_pham;

select min(so_luong) as so_luong_thap_nhat
from san_pham;

select sum(so_luong) as tong_so_luong_san_pham
from san_pham;

SELECT *
FROM hoa_don
WHERE trang_thai = 'chua thanh toan'
AND MONTH(ngay_mua_hang) = 2
AND YEAR(ngay_mua_hang) = 2026;      

SELECT ma_hoa_don, COUNT(ma_san_pham) AS so_loai_san_pham
FROM hoa_don_chi_tiet
GROUP BY ma_hoa_don;

SELECT ma_hoa_don, COUNT(ma_san_pham) AS so_loai_san_pham
FROM hoa_don_chi_tiet
GROUP BY ma_hoa_don
HAVING COUNT(ma_san_pham) >= 5;  
    
SELECT ma_hoa_don, ngay_mua_hang, ma_khach_hang
FROM hoa_don
ORDER BY ngay_mua_hang DESC;   