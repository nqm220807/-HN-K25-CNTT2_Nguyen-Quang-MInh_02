create database HoiGYM88;
use HoiGYM88;

create table members (
    member_id varchar(5) primary key,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(15) not null,
    membership_type varchar(50) not null,
    join_date date not null
);

create table trainers (
    trainer_id varchar(5) primary key,
    full_name varchar(100) not null,
    specialty varchar(100) not null,
    experience int not null,
    salary decimal(12,2) not null
);

create table classes (
    class_id varchar(5) primary key,
    class_name varchar(100) not null unique,
    trainer_id varchar(5) not null,
    schedule_time datetime not null,
    max_capacity int not null,
    fee decimal(10,2) not null,
    constraint chk_fee check (fee >= 0),
    foreign key (trainer_id) references trainers(trainer_id)
);

create table enrollments (
    enrollment_id int auto_increment primary key,
    class_id varchar(5) not null,
    member_id varchar(5) not null,
    status varchar(20) default 'Pending',
    enroll_date date not null,
    foreign key (class_id) references classes(class_id),
    foreign key (member_id) references members(member_id),
    unique (class_id, member_id)
);

insert into members values
('M01','Nguyễn Văn An','an.nguyen@gmail.com','0912345678','Premium','2025-01-15'),
('M02','Trần Thị Bình','binh.tran@gmail.com','0987654321','VIP','2025-02-20'),
('M03','Lê Hoàng Cường','cuong.le@gmail.com','0978123456','Basic','2025-03-10'),
('M04','Phạm Minh Dũng','dung.pham@gmail.com','0909876543','Premium','2025-04-05');

insert into trainers values
('T01','Coach HoiGym','Strength Training',8,25000000),
('T02','Huấn luyện viên Lan','Yoga & Pilates',6,18000000),
('T03','Coach Minh','Functional Fitness',10,30000000);

insert into classes values
('C01','Morning Strength','T01','2025-11-10 06:30:00',20,150000),
('C02','Yoga Flow','T02','2025-11-10 17:30:00',15,120000),
('C03','HIIT Burn','T03','2025-11-11 18:00:00',18,180000),
('C04','Power Lifting','T01','2025-11-12 07:00:00',12,200000);

insert into enrollments (enrollment_id,class_id,member_id,status,enroll_date) values
(1,'C01','M01','Confirmed','2025-11-01'),
(2,'C02','M02','Confirmed','2025-11-02'),
(3,'C01','M03','Canceled','2025-11-03'),
(4,'C04','M01','Confirmed','2025-11-05'),
(5,'C03','M04','Pending','2025-11-06');


update classes
set fee = fee * 1.2
where class_id = 'C03';

update members
set membership_type = 'VIP Elite'
where member_id = 'M02';

delete from enrollments
where status = 'Canceled';

alter table members
add gender varchar(10);

select c.*
from classes c
join trainers t on c.trainer_id = t.trainer_id
where t.specialty like '%Strength%'
   or t.specialty like '%Fitness%';

select full_name, email
from members
where full_name like '%n%';

select class_id, class_name, schedule_time
from classes
order by schedule_time asc;

select *
from classes
order by fee asc
limit 3;

select c.class_name, t.specialty
from classes c
join trainers t on c.trainer_id = t.trainer_id
limit 2 offset 1;

update classes
set fee = fee * 0.85
where hour(schedule_time) < 12;

update members
set full_name = upper(full_name);

delete from enrollments
where class_id in (select class_id from classes where fee = 0);

delete from classes
where fee = 0;


select e.enrollment_id,
       m.full_name,
       c.class_name,
       t.full_name as trainer_full_name
from enrollments e
join members m on e.member_id = m.member_id
join classes c on e.class_id = c.class_id
join trainers t on c.trainer_id = t.trainer_id
where e.status = 'Confirmed';

select c.class_name, c.schedule_time
from classes c
left join enrollments e on c.class_id = e.class_id;

select status, count(*) as total
from enrollments
group by status;

select m.full_name, count(e.class_id) as total_classes
from members m
join enrollments e on m.member_id = e.member_id
group by m.member_id
having count(e.class_id) >= 2;

select *
from classes
where fee < (select avg(fee) from classes);