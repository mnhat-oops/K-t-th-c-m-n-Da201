create database Student_Management;
use Student_Management;
-- Câu 1: Tạo CSDL và các bảng
-- Tạo bảng students
create table students (
student_id int primary key auto_increment,
student_name varchar(100) not null,
email varchar(100) not null unique,
phone varchar(15),
address varchar(255)
);
-- Tạo bảng courses
create table courses (
course_id int primary key auto_increment,
course_name varchar(100) not null,
descriptinon text,
credits int not null check (credits > 0)
);
-- Tạo bảng enrollments
create table enrollments (
enrollment_id int primary key auto_increment,
student_id int not null,
course_id int not null,
score decimal(4, 2) check (score between 0.00 and 10.00),
enrollment_date date not null,
foreign key (student_id) references students(student_id),
foreign key (course_id) references courses(course_id),
unique key (student_id, course_id)
);
-- Câu 2: Thêm dữ liệu
-- Thêm dữ liệu vào bảng students
insert into students (student_name, email, phone, address) values
('Nguyen Van An', 'an@example.com', '0901111111', 'Ha Noi'),
('Tran Thi Bich', 'bich@example.com', '0902222222', 'Hai Phong'),
('Le Van Cuong', 'cuong@example.com', '0903333333', 'Da Nang'),
('Nguyen Thi Dung', 'dung@example.com', '0904444444', 'Hue'),
('Pham Van Em', 'em@example.com', '0905555555', 'TP HCM'),
('Hoang Thi Phuong', 'phuong@example.com', '0906666666', 'Can Tho'),
('Ngo Van Giang', 'giang@example.com', '0907777777', 'Ha Noi'),
('Vu Thi Hoa', 'hoa@example.com', '0908888888', 'Nam Dinh'),
('Bui Van Hung', 'hung@example.com', '0909999999', 'Ha Noi'),
('Nguyen Van Khoi', 'khoi@example.com', '0910000000', 'TP HCM');
-- Thêm dữ liệu vào bảng courses
insert into courses (course_name, descriptinon, credits) values
('Co so du lieu', 'Nhap mon SQL', 3),
('Lap trinh Web', 'HTML, CSS, JS', 3),
('Cau truc du lieu', 'Giai thuat C++', 4),
('He dieu hanh', 'Linux, Windows', 3),
('Mang may tinh', 'TCP/IP', 3),
('Tri tue nhan tao', 'AI basics', 4),
('Ky thuat phan mem', 'Quan ly du an', 3),
('Toan cao cap', 'Toan A1', 4),
('Vat ly dai cuong', 'Vat ly co ban', 3),
('Lich su my thuat', 'Mon tu chon', 2);
-- Thêm dữ liệu vào bảng enrollments
insert into enrollments (student_id, course_id, score, enrollment_date) values
(1, 1, 8.5, '2024-01-10'),
(2, 2, 7.0, '2024-01-11'),
(3, 3, 9.0, '2024-01-12'),
(4, 4, 6.5, '2024-01-13'),
(5, 5, 8.0, '2024-01-14'),
(6, 6, 5.5, '2024-01-15'),
(7, 7, 9.5, '2024-01-16'),
(8, 8, 4.0, '2024-01-17'),
(9, 9, 7.5, '2024-01-18'),
(10, 10, 1.5, '2024-01-19');

-- Câu 3: Cập nhật dữ liệu
update courses
set credits = 4
where course_name = 'Lap trinh Web';
update enrollments
set score = 9
where student_id = 1;

-- Câu 4: Cập nhật dữ liệu
delete from enrollments
where score < 2;
delete from courses
where couser_id = 'Lich su my thuat';

-- Câu 5: Truy vấn cơ bản
-- Lấy ra danh sách sinh viên có quê quán (address) là "Ha Noi".
select student_name
from students
where address = 'Ha Noi';
-- Lấy ra danh sách các môn học có số tín chỉ (credits) lớn hơn 3.
select course_name
from courses
where credits > 3;
-- Tìm kiếm các môn học có tên bắt đầu bằng chữ "C".
select course_name
from courses
where course_name like 'C%';
-- Lấy ra danh sách điểm số (score) trong khoảng từ 6.0 đến 8.0.
select score
from enrollments
where score between 6.0 and 8.0;
-- Lấy ra 3 sinh viên có mã sinh viên (student_id) cao nhất
select *
from students
order by price DESC
limit 3;

-- Câu 6: Truy vấn nhiều bảng
-- Lấy ra danh sách gồm: Tên sinh viên (student_name), Tên môn học (course_name) và Điểm số (score) của họ.
select student_name, course_name, score
from students, courses, enrollments;
-- Lấy ra danh sách tên sinh viên và địa chỉ của những bạn đã đăng ký học môn "Co so du lieu".
select student_name, address
from courses 
where course_name = 'Co so du lieu';
-- Hiển thị tên môn học và điểm số của những môn có điểm số trên 8.0.

-- Hiển thị danh sách các môn học có số tín chỉ (credits) là 3 và tên của sinh viên đang theo học môn đó.


