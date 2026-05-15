create database Employees_manager;
use Employees_manager;

create table Employees (
	employee_id int primary key auto_increment,
    full_name varchar(30) not null,
    email varchar(30) not null unique,
    phone_number varchar(15) unique,
    hire_date datetime default current_timestamp,
    salary decimal(10,2) check	(salary > 0)
);

create table Employee_Details (
	detail_id int primary key auto_increment,
    employee_id int unique,
    foreign key(employee_id) references employees(employee_id),
    citizen_id varchar(15) not null unique,
    address varchar(30) not null,
    working_status varchar(15)
);

create table Departments (
	department_id int primary key auto_increment,
	department_name varchar(20) not null unique,
    description varchar(30) null
);

create table Projects (
	project_id int primary key auto_increment,
    project_name varchar(30) not null,
    department_id int,
    foreign key(department_id) references Departments(department_id),
    budget decimal(10,2) check(budget>0),
    project_status enum('Pending','Doing','Done')
);
create table Work_Assignments (
	assignment_id int primary key auto_increment,
    employee_id int,
    foreign key (employee_id) references employees(employee_id),
    project_id int,
    foreign key(project_id) references Projects(project_id),
    start_date date,
    deadline date,
    completed_date date null
);

insert into Employees values
('1','Nguyen Van A','anv@gmail.com','0901234567','2022-01-15','12000000'),
('2','Tran Thi B','btt@gmail.com','0912345678','2021-05-20','18000000'),
('3','Le Van C','cle@yahoo.com','0922334455','2023-02-10','9500000'),
('4','Pham Minh D','dpham@hotmail.com','0933445566','2020-11-05','22000000'),
('5','Hoang Anh E','ehoang@gmail.com','0944556677','2023-01-12','15000000');

insert into Employee_Details values
('1','1','123456789','Ha Noi','Active'),
('2','2','234567890','Hai Phong','Active'),
('3','3','345678901','Da Nang','Inactive'),
('4','4','456789012','Ho Chi Minh','Active'),
('5','5','567890123','Can Tho','Active');

insert into Departments values
('1','IT','Phòng công nghệ thông tin'),
('2','HR','Phòng nhân sự'),
('3','Marketing',' Phòng marketing'),
('4','Finance','Phòng tài chính'),
('5','Sales','Phòng kinh doanh');

insert into Projects values
('1','Website Company','1','50000000','Doing'),
('2','Recruitment 2025','2','20000000','Pending'),
('3','Ads Campaign','3','30000000','Doing'),
('4','Accounting System','4','45000000','Done'),
('5','Customer Expansion','5','25000000','Pending');

insert into Work_Assignments values
('101','1','1','2024-01-10','2024-02-10',NULL),
('102','2','2','2024-02-01','2024-03-01','2024-02-25'),
('103','3','3','2024-03-05','2024-04-05',Null),
('104','4','4','2023-10-10','2023-12-10','2023-12-05'),
('105','5','5','2024-04-01','2024-05-01',Null);

-- tăng thêm 5.000.000 VNĐ ngân sách cho các dự án thỏa mãn đồng thời: Thuộc phòng ban 'IT'.
update Projects
set budget=budget+5000000
where department_id = 1;
-- Viết câu lệnh xóa các bản ghi trong Work_Assignments thỏa mãn: Đã hoàn thành (completed_date IS NOT NULL) và có ngày bắt đầu trước năm 2024
delete From Work_Assignments
where completed_date IS NOT NULL and year(start_date)<2024;

-- Liệt kê các thông tin dự án gồm project_id, project_name, budget của những dự án thuộc phòng ban 'IT' và có ngân sách lớn hơn 30.000.000.
select project_id, project_name, budget
from Projects
where department_id = 1 and budget > 30000000;
--  Liệt kê các thông tin nhân viên gồm employee_id, full_name, email của những nhân viên có ngày vào làm trong năm 2022 và email thuộc tên miền '@gmail.com'.
select employee_id, full_name, email
from Employees
where year(hire_date)=2022 and email like '%@gmail.com%';
--  Liệt kê danh sách nhân viên gồm employee_id, full_name, salary, trong đó danh sách được sắp xếp theo lương giảm dần và chỉ hiển thị 3 nhân viên bắt đầu từ người thứ 2 (bỏ qua người lương cao nhất).
select employee_id, full_name, salary
from Employees
order by salary desc
limit 3 offset 1;
-- Tạo một chỉ mục (index) tên idx_assignment_dates trên bảng Work_Assignments dựa trên hai cột start_date và completed_date nhằm tối ưu truy vấn.
CREATE INDEX  idx_assignment_dates 
ON Work_Assignments  (start_date , completed_date );
