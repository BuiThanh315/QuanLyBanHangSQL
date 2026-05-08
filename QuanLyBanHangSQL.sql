create database `QuanLyBanHang`;

use QuanLyBanHang;

create table Customer(
cID int auto_increment primary key,
cName varchar(50) not null,
cAge int
);

create table Orders(
oID int auto_increment primary key,
cID int,
oDate datetime,
oTotalPrice float
);

create table Product(
pID int auto_increment primary key,
pName varchar(50) not null,
pPrice float
);

create table OrderDetail(
oID int not null,
pID int not null,
odQTY int check (odQTY > 0),
primary key (oID, pID),
foreign key(oID) references Orders(oID),
foreign key(pID) references Product(pID)
);

insert into Customer(cName, cAge)
values
	('Minh Quan', 10),
    ('Ngoc Qanh', 20),
    ('Hong Ha', 50);

insert into Orders(cID, oDate, oTotalPrice)
values 
	(1, '2006-3-21', null),
    (2, '2006-3-23', null),
    (1, '2006-3-16', null);
    
insert into Product(pName, pPrice)
values
	('May Giat', 3),
    ('Tu Lanh', 5),
    ('Dieu Hoa', 7),
    ('Quat', 1),
    ('Bep Dien', 2);
    
insert into OrderDetail()
values
	(1,1,3),
    (1,3,7),
    (1,4,2),
    (2,1,1),
    (3,1,8),
    (2,5,4),
    (2,3,3);
    
select oID, oDate, oTotalPrice from Orders;

select C.cName as Customer_Name, P.pName as Product_Name
from Customer C inner join Orders O on C.cID = O.cID
				inner join OrderDetail Od on O.oID = od.oID
				inner join Product P on Od.pID = P.pID;
                
select C.cName as Customer_Name
from Customer C left join Orders O on C.cID = O.cID
where O.oID is null;

select o.oID as Ma_Hoa_Don, o.oDate as Ngay_Ban, SUM(od.odQTY * p.pPrice) as Tong_Gia_Tien
from Orders o inner join OrderDetail od on o.oID = od.oID
			inner join Product p on od.pID = p.pID
group by o.oID, o.oDate;