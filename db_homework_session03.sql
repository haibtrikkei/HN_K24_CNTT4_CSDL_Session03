create database db_homework_cntt4_session03;

use db_homework_cntt4_session03;

create table student(
	stu_id int auto_increment primary key,
    full_name varchar(50),
    gender bit,
    birthday date,
    address varchar(200),
    class_name varchar(100)
);

create table subject(
	subject_id int auto_increment primary key,
    subject_name varchar(100) not null unique,
    semester int check(semester>=1),
    credit int check(credit>=1)
);

create table enrollment(
	stu_id int not null,
    subject_id int not null,
    primary key(stu_id,subject_id),
    foreign key(stu_id) references student(stu_id),
    foreign key(subject_id) references subject(subject_id)
);

create table score(
	stu_id int not null,
    subject_id int not null,
    times int not null check(times>=1),
    exam_date date,
    mark decimal(4,2),
    primary key(stu_id,subject_id,times),
    foreign key(stu_id) references student(stu_id),
    foreign key(subject_id) references subject(subject_id)
);
-- Thêm một sinh viên mới
select * from student;
insert into student(full_name,gender,birthday,address,class_name) values
('Nguyễn Đức Bình',1,'2005-05-11','Gia Lâm - Hà Nội','CNTT04'),
('Trần Thanh Vân',0,'2005-12-22','Sóc Sơn - Hà Nội','CNTT04'),
('Nguyễn Đức Bình',1,'2005-12-31','Đông Anh - Hà Nội','CNTT04');

-- Đăng ký ít nhất 2 môn học cho sinh viên đó
select * from subject;
insert into subject(subject_name,semester,credit) values
('Lập trình C',1,3),
('Lập trình Java',2,4),
('Lập trình Python',3,3);

select * from enrollment;
insert into enrollment(stu_id,subject_id) values
(4,1),
(4,2),
(4,3);

-- Thêm và cập nhật điểm cho sinh viên vừa thêm
select * from score;
insert into score(stu_id,subject_id,times,exam_date,mark) values
(4,1,1,'2025-12-25',3),
(4,1,2,'2025-12-27',7),
(4,2,1,'2025-12-25',8);

-- Xóa một lượt đăng ký không hợp lệ
select * from enrollment;

delete from enrollment where stu_id=4 and subject_id=3;

-- Lấy ra danh sách sinh viên và điểm số tương ứng
select * from score;

select st.stu_id, st.full_name,st.class_name,sb.subject_name,
sc.times as 'Lần thi', sc.exam_date as 'Ngày thi', sc.mark as 'Điểm' from student st
join score sc on st.stu_id = sc.stu_id join subject sb on
sc.subject_id = sb.subject_id;