create database db_cntt4_homework_session02;

use db_cntt4_homework_session02;

create table lop_hoc(
	ma_lop char(15) not null primary key,
    ten_lop varchar(100) not null unique,
    mo_ta text,
    trang_thai bit
);

create table giang_vien(
	ma_giang_vien char(10) not null primary key,
    ho_ten varchar(50),
    gioi_tinh bit,
    ngay_sinh date,
    que_quan varchar(200),
    email varchar(100) not null unique,
    so_dien_thoai varchar(15) not null unique
);

create table sinh_vien(
	ma_sinh_vien char(15) not null primary key,
    ho_ten varchar(50),
    gioi_tinh bit,
    ngay_sinh date,
    quequan varchar(200),
    email varchar(100) not null unique,
    so_dien_thoai varchar(15) not null unique,
    ma_lop char(15),
    foreign key(ma_lop) references lop_hoc(ma_lop)
);

create table mon_hoc(
	ma_mon_hoc varchar(15) not null primary key,
    ten_mon_hoc varchar(100) not null unique,
    hoc_ky int check (hoc_ky>=1 and hoc_ky<=8),
    so_tin_chi int check(so_tin_chi>=1)
);

create table dang_ky_mon_hoc(
	ma_sinh_vien char(15) not null,
    ma_mon_hoc varchar(15) not null,
    ma_giang_vien char(10) not null,
    lan_hoc int check (lan_hoc>=0),
    ngay_bat_dau date default (current_date()),
    lich_hoc text,
    primary key(ma_sinh_vien,ma_mon_hoc,ma_giang_vien),
    foreign key(ma_sinh_vien) references sinh_vien(ma_sinh_vien),
    foreign key(ma_mon_hoc) references mon_hoc(ma_mon_hoc),
    foreign key(ma_giang_vien) references giang_vien(ma_giang_vien)
);

create table ket_qua_hoc_tap(
	ma_sinh_vien char(15) not null,
    ma_mon_hoc varchar(15) not null,
    lan_thi int check(lan_thi>=1),
    ngay_thi date default (current_date()),
    diem decimal(4,2) check(diem>=0 and diem<=10),
    primary key(ma_sinh_vien,ma_mon_hoc,lan_thi),
    foreign key(ma_sinh_vien) references sinh_vien(ma_sinh_vien),
    foreign key(ma_mon_hoc) references mon_hoc(ma_mon_hoc)
);

-- THÊM DỮ LIỆU VÀO BẢNG LỚP HỌC
select * from lop_hoc;

insert into lop_hoc(ma_lop,ten_lop,mo_ta,trang_thai) values
('hn-k24-cntt01','Lớp CNTT01 K24 PTIT','Lớp lập trình viên 01 khoá 24 PTIT Hà Nội',1),
('hn-k24-cntt02','Lớp CNTT02 K24 PTIT','Lớp lập trình viên 02 khoá 24 PTIT Hà Nội',1),
('hn-k24-cntt03','Lớp CNTT03 K24 PTIT','Lớp lập trình viên 03 khoá 24 PTIT Hà Nội',1),
('hn-k24-cntt04','Lớp CNTT04 K24 PTIT','Lớp lập trình viên 04 khoá 24 PTIT Hà Nội',1);

-- THÊM DỮ LIỆU VÀO BẢNG giang_vien
select * from giang_vien;
insert into giang_vien(ma_giang_vien,ho_ten,gioi_tinh,ngay_sinh,que_quan,email,so_dien_thoai) values
('gv01','Nguyễn Văn Cường',1,'1995-02-14','Bắc Ninh','cuong@gmail.com','0912332434'),
('gv02','Nguyễn Văn Nam',1,'1993-11-26','Hà Nội','nam@gmail.com','084135567'),
('gv03','Nguyễn Thuý Hằng',0,'1994-05-08','Hải Phòng','hang@gmail.com','086636144'),
('gv04','Trần Thanh Vân',0,'1995-10-24','Thái Nguyên','van@gmail.com','0902335475');

-- Sử dụng câu lệnh update, thay đổi tên lớp 'Lớp CNTT03 K24 PTIT" thành 'Lớp cử nhân CNTT03 PTIT'
update lop_hoc set ten_lop = 'Lớp cử nhân CNTT03 PTIT' where ma_lop = 'hn-k24-cntt03';