create database edu_pro;
use edu_pro;

create table giang_vien (
    id int primary key auto_increment,
    ten_giang_vien varchar(100)
);

create table khoa_hoc (
    id int primary key auto_increment,
    ten_khoa_hoc varchar(100),
    giang_vien_id int,
    foreign key (giang_vien_id) references giang_vien(id)
);

create table sinh_vien (
    id int primary key auto_increment,
    ten_sinh_vien varchar(100),
    ngay_sinh date
);

create table bang_diem (
    id int primary key auto_increment,
    sinh_vien_id int,
    khoa_hoc_id int,
    diem_thi float,
    foreign key (sinh_vien_id) references sinh_vien(id),
    foreign key (khoa_hoc_id) references khoa_hoc(id)
);

insert into giang_vien (ten_giang_vien) values
('nguyen van a'),
('tran thi b'),
('le van c');

insert into khoa_hoc (ten_khoa_hoc, giang_vien_id) values
('lap trinh web', 1),
('co so du lieu', 2),
('tri tue nhan tao', null);

insert into sinh_vien (ten_sinh_vien, ngay_sinh) values
('pham van an', '2005-03-12'),
('nguyen thi binh', '2004-07-21'),
('le van cuong', '2005-11-05');

insert into bang_diem (sinh_vien_id, khoa_hoc_id, diem_thi) values
(1, 1, 8.5),
(2, 1, 9.0),
(3, 2, 7.5),
(1, 2, 8.0);

select kh.id as ma_khoa_hoc, kh.ten_khoa_hoc, gv.ten_giang_vien
from khoa_hoc kh
left join giang_vien gv
on kh.giang_vien_id = gv.id;

select sv.id as ma_sinh_vien, sv.ten_sinh_vien, sv.ngay_sinh
from sinh_vien sv
where year(sv.ngay_sinh) = 2005;

select sv.ten_sinh_vien, sv.id as ma_sinh_vien, bd.diem_thi
from bang_diem bd
inner join sinh_vien sv
on bd.sinh_vien_id = sv.id
inner join khoa_hoc kh
on bd.khoa_hoc_id = kh.id
where kh.ten_khoa_hoc = 'lap trinh web'
order by bd.diem_thi desc;

select sv.ten_sinh_vien, kh.ten_khoa_hoc, gv.ten_giang_vien
from bang_diem bd
inner join sinh_vien sv
on bd.sinh_vien_id = sv.id
inner join khoa_hoc kh
on bd.khoa_hoc_id = kh.id
left join giang_vien gv
on kh.giang_vien_id = gv.id;