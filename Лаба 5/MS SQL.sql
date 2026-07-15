-- добавление ролей
insert into Roles(role_name, description) values
('admin', 'Администратор'),
('manager', 'Менеджер'),
('client', 'Клиент')

select * from Roles;

-- добавление пользователей
insert into Users (role_id, name, surname, phone, email, city, reg_date)
values
(3,'Anna','Ivanova','1000001','anna1@mail.com','Warsaw','2023-01-10'),
(3,'Ivan','Petrov','1000002','ivan2@mail.com','Berlin','2023-02-15'),
(3,'Olga','Sidorova','1000003','olga3@mail.com','Paris','2023-03-20'),
(3,'John','Smith','1000004','john4@mail.com','London','2023-04-05'),
(3,'Maria','Garcia','1000005','maria5@mail.com','Madrid','2023-05-11'),
(3,'Luca','Rossi','1000006','luca6@mail.com','Rome','2023-06-18'),
(3,'Emma','Brown','1000007','emma7@mail.com','Dublin','2023-07-22'),
(3,'Noah','Wilson','1000008','noah8@mail.com','Toronto','2023-08-30'),
(3,'Sofia','Martinez','1000009','sofia9@mail.com','Lisbon','2023-09-14'),
(3,'Liam','Anderson','1000010','liam10@mail.com','Oslo','2023-10-02'),
(3,'Mia','Taylor','1000011','mia11@mail.com','Vienna','2023-11-09'),
(3,'Ethan','Thomas','1000012','ethan12@mail.com','Prague','2023-12-12'),
(3,'Isabella','Moore','1000013','isabella13@mail.com','Brussels','2024-01-07'),
(3,'James','Jackson','1000014','james14@mail.com','Amsterdam','2024-02-16'),
(3,'Charlotte','White','1000015','charlotte15@mail.com','Zurich','2024-03-03'),
(3,'Benjamin','Harris','1000016','benjamin16@mail.com','Athens','2024-04-21'),
(3,'Amelia','Martin','1000017','amelia17@mail.com','Stockholm','2024-05-17'),
(3,'Lucas','Thompson','1000018','lucas18@mail.com','Copenhagen','2024-06-09'),
(3,'Harper','Lee','1000019','harper19@mail.com','Helsinki','2024-07-28'),
(3,'Daniel','Clark','1000020','daniel20@mail.com','Budapest','2024-08-19');

select * from Users;

-- добавление учетных данных
insert into User_credentials (user_id, username, password_hash, salt)
values
(4,'anna1','hash1','salt1'),
(5,'ivan2','hash2','salt2'),
(6,'olga3','hash3','salt3'),
(7,'john4','hash4','salt4'),
(8,'maria5','hash5','salt5'),
(9,'luca6','hash6','salt6'),
(10,'emma7','hash7','salt7'),
(11,'noah8','hash8','salt8'),
(12,'sofia9','hash9','salt9'),
(13,'liam10','hash10','salt10'),
(14,'mia11','hash11','salt11'),
(15,'ethan12','hash12','salt12'),
(16,'isabella13','hash13','salt13'),
(17,'james14','hash14','salt14'),
(18,'charlotte15','hash15','salt15'),
(19,'benjamin16','hash16','salt16'),
(20,'amelia17','hash17','salt17'),
(21,'lucas18','hash18','salt18'),
(22,'harper19','hash19','salt19'),
(23,'daniel20','hash20','salt20');

select * from User_credentials;

-- добавление стран и городов к ним
insert into Locations (location_name, description, location_type, location_node)
values
('Italy','Country in Europe','country', hierarchyid::Parse('/1/')),
('Spain','Country in Europe','country', hierarchyid::Parse('/2/')),
('France','Country in Europe','country', hierarchyid::Parse('/3/')),
('Germany','Country in Europe','country', hierarchyid::Parse('/4/')),
('Portugal','Country in Europe','country', hierarchyid::Parse('/5/')),
('Greece','Country in Europe','country', hierarchyid::Parse('/6/')),
('Norway','Country in Europe','country', hierarchyid::Parse('/7/')),
('Sweden','Country in Europe','country', hierarchyid::Parse('/8/')),
('Denmark','Country in Europe','country', hierarchyid::Parse('/9/')),
('Finland','Country in Europe','country', hierarchyid::Parse('/10/')),
('Austria','Country in Europe','country', hierarchyid::Parse('/11/')),
('Switzerland','Country in Europe','country', hierarchyid::Parse('/12/')),
('Belgium','Country in Europe','country', hierarchyid::Parse('/13/')),
('Netherlands','Country in Europe','country', hierarchyid::Parse('/14/')),
('Poland','Country in Europe','country', hierarchyid::Parse('/15/')),
('Czech Republic','Country in Europe','country', hierarchyid::Parse('/16/')),
('Hungary','Country in Europe','country', hierarchyid::Parse('/17/')),
('Ireland','Country in Europe','country', hierarchyid::Parse('/18/')),
('United Kingdom','Country in Europe','country', hierarchyid::Parse('/19/')),
('Canada','Country in North America','country', hierarchyid::Parse('/20/'));

insert into Locations (location_name, description, location_type, location_node)
values
('Rome','Capital of Italy','city', hierarchyid::Parse('/1/1/')),
('Milan','City in Italy','city', hierarchyid::Parse('/1/2/'));

insert into Locations values
('Madrid','Capital of Spain','city', hierarchyid::Parse('/2/1/')),
('Barcelona','City in Spain','city', hierarchyid::Parse('/2/2/'));

insert into Locations values
('Paris','Capital of France','city', hierarchyid::Parse('/3/1/')),
('Nice','City in France','city', hierarchyid::Parse('/3/2/'));

insert into Locations values
('Berlin','Capital of Germany','city', hierarchyid::Parse('/4/1/')),
('Munich','City in Germany','city', hierarchyid::Parse('/4/2/'));

insert into Locations values
('Lisbon','Capital of Portugal','city', hierarchyid::Parse('/5/1/')),
('Porto','City in Portugal','city', hierarchyid::Parse('/5/2/'));

select * from Locations;

-- добавляем отели
insert into Hotels (location_id, name, rating, address, description)
values
(63,'Rome Grand Hotel',4.5,'Rome Center','Luxury hotel in Rome'),
(64,'Milan Comfort Stay',4.2,'Milan Downtown','Business hotel'),
(65,'Madrid Palace',4.7,'Madrid Center','Premium hotel'),
(66,'Barcelona Beach Resort',4.6,'Barcelona Coast','Beach hotel'),
(67,'Paris Luxury Suites',5,'Paris Center','5 star hotel'),
(68,'Nice Sea View',4.3,'Nice Coast','Sea view hotel'),
(69,'Berlin Central Hotel',4.1,'Berlin Mitte','City hotel'),
(70,'Munich Royal Stay',4.4,'Munich Center','Classic German hotel'),
(71,'Lisbon Ocean Hotel',4.5,'Lisbon Coast','Ocean view'),
(72,'Porto Riverside',4.2,'Porto Center','Riverside hotel'),
(63,'Vienna Classic',4.6,'Vienna Center','Elegant hotel'),
(64,'Zurich Premium',4.8,'Zurich Center','Luxury stay'),
(65,'Brussels Comfort',4.0,'Brussels Center','Comfort hotel'),
(66,'Amsterdam Canal View',4.7,'Amsterdam Center','Canal hotel'),
(67,'Warsaw Business Hotel',4.1,'Warsaw Center','Business hotel'),
(68,'Prague Castle Stay',4.4,'Prague Center','Historical hotel'),
(69,'Budapest Danube Hotel',4.3,'Budapest Center','Danube view'),
(70,'Dublin Green Park',4.2,'Dublin Center','Cozy hotel'),
(71,'London Royal Palace',4.9,'London Central','Royal luxury'),
(72,'Toronto Lake Hotel',4.5,'Toronto Downtown','Lakefront hotel');

select * from Hotels;

-- добавляем путевки
insert into Travel_packages
(hotel_id,name,start_date,end_date,price,article)
values
(6,'Rome Spring 2023','2023-03-01','2023-03-10',1200,'ROM001'),
(7,'Milan Summer 2023','2023-07-05','2023-07-15',1400,'MIL001'),
(8,'Madrid Autumn 2023','2023-10-01','2023-10-08',1100,'MAD001'),
(9,'Barcelona Beach 2023','2023-08-01','2023-08-12',1600,'BAR001'),
(10,'Paris Luxury 2024','2024-04-01','2024-04-10',2000,'PAR001'),
(11,'Nice Weekend 2024','2024-06-01','2024-06-05',900,'NIC001'),
(12,'Berlin Tour 2024','2024-05-01','2024-05-07',1000,'BER001'),
(13,'Munich Oktoberfest','2024-09-20','2024-09-30',1700,'MUN001'),
(14,'Lisbon Holiday','2024-07-01','2024-07-10',1300,'LIS001'),
(15,'Porto Wine Trip','2024-10-01','2024-10-06',1150,'POR001'),
(16,'Vienna Classic','2025-01-10','2025-01-18',1500,'VIE001'),
(17,'Zurich Snow','2025-02-01','2025-02-08',2100,'ZUR001'),
(18,'Brussels Weekend','2025-03-01','2025-03-05',850,'BRU001'),
(19,'Amsterdam Spring','2025-04-01','2025-04-09',1450,'AMS001'),
(20,'Warsaw City Tour','2025-05-01','2025-05-07',950,'WAR001'),
(21,'Prague Castle Tour','2023-11-01','2023-11-08',1200,'PRA001'),
(22,'Budapest Spa Trip','2024-03-15','2024-03-22',1250,'BUD001'),
(23,'Dublin Adventure','2024-08-15','2024-08-25',1550,'DUB001'),
(24,'London Royal Tour','2023-12-01','2023-12-10',2200,'LON001'),
(25,'Toronto Experience','2024-09-01','2024-09-12',2300,'TOR001');

select * from Travel_packages;

-- добавляем заказы
insert into Orders (user_id, travel_package_id, status)
values
(23,21,'confirmed'),
(21,2,'delivered'),
(22,3,'created'),
(4,4,'confirmed'),
(5,5,'delivered'),
(6,6,'cancelled'),
(7,7,'confirmed'),
(8,8,'sent'),
(9,9,'delivered'),
(10,10,'confirmed'),
(11,11,'created'),
(12,12,'confirmed'),
(13,13,'delivered'),
(14,14,'confirmed'),
(15,15,'sent'),
(16,16,'delivered'),
(17,17,'confirmed'),
(18,18,'delivered'),
(19,19,'sent'),
(20,20,'confirmed'),
(23,5,'delivered'),
(22,7,'confirmed'),
(21,9,'sent'),
(4,11,'delivered'),
(5,13,'confirmed'),
(6,15,'cancelled'),
(7,17,'confirmed'),
(8,19,'delivered'),
(9,21,'sent'),
(10,2,'confirmed'),
(11,3,'delivered'),
(12,4,'confirmed'),
(13,6,'sent'),
(14,8,'delivered'),
(15,10,'confirmed'),
(16,12,'sent'),
(17,14,'delivered'),
(18,16,'confirmed'),
(19,18,'sent'),
(20,20,'delivered');

select * from User_credentials
select * from Travel_packages;
select * from Orders;

-- добавляем оплаты
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values
(6,1,1200,'completed','2025-01-10'),
(7,1,980,'completed','2025-01-12'),
(8,1,1500,'pending','2025-01-15'),
(9,1,760,'completed','2025-01-18'),
(10,1,2100,'completed','2025-01-20'),
(11,1,1340,'failed','2025-01-22'),
(12,1,890,'completed','2025-01-25'),
(13,1,1750,'completed','2025-01-28'),
(14,1,640,'completed','2025-02-01'),
(15,1,2300,'pending','2025-02-03'),

(16,1,1420,'completed','2025-02-05'),
(17,1,1180,'completed','2025-02-08'),
(18,1,990,'completed','2025-02-10'),
(19,1,1670,'completed','2025-02-12'),
(20,1,2450,'pending','2025-02-15'),
(21,1,870,'completed','2025-02-18'),
(22,1,1320,'completed','2025-02-20'),
(23,1,1540,'cancelled','2025-02-22'),
(24,1,1780,'completed','2025-02-25'),
(25,1,920,'completed','2025-02-28'),

(26,1,1600,'completed','2025-03-02'),
(27,1,1100,'completed','2025-03-05'),
(28,1,1490,'pending','2025-03-07'),
(29,1,980,'completed','2025-03-10'),
(30,1,2150,'completed','2025-03-12'),
(31,1,1350,'completed','2025-03-15'),
(32,1,840,'completed','2025-03-18'),
(33,1,1920,'failed','2025-03-20'),
(34,1,1280,'completed','2025-03-22'),
(35,1,1760,'completed','2025-03-25'),

(36,1,1430,'completed','2025-03-28'),
(37,1,990,'completed','2025-04-01'),
(38,1,1680,'pending','2025-04-03'),
(39,1,1570,'completed','2025-04-05'),
(40,1,2020,'completed','2025-04-08'),
(41,1,870,'completed','2025-04-10'),
(42,1,1490,'cancelled','2025-04-12'),
(43,1,1850,'completed','2025-04-15'),
(44,1,2390,'completed','2025-04-18'),
(45,1,910,'completed','2025-04-20'),

(6,1,600,'completed','2025-04-22'),
(7,1,490,'completed','2025-04-23'),
(8,1,750,'completed','2025-04-24'),
(9,1,380,'completed','2025-04-25'),
(10,1,1050,'completed','2025-04-26'),
(11,1,670,'pending','2025-04-27'),
(12,1,445,'completed','2025-04-28'),
(13,1,875,'completed','2025-04-29'),
(14,1,320,'completed','2025-04-30'),
(15,1,1150,'completed','2025-05-01'),

(16,1,710,'completed','2025-05-02'),
(17,1,590,'cancelled','2025-05-03'),
(18,1,495,'completed','2025-05-04'),
(19,1,835,'completed','2025-05-05'),
(20,1,1225,'completed','2025-05-06'),
(21,1,435,'completed','2025-05-07'),
(22,1,660,'completed','2025-05-08'),
(23,1,770,'pending','2025-05-09'),
(24,1,890,'completed','2025-05-10'),
(25,1,460,'completed','2025-05-11');



-- Вычисление общей суммы оплаченных заказов помесячно, поквартально, за полугодие и за год
select MONTH_, QUARTER_, HALFYEAR_, YEAR_, 
sum(payment_amount) as TOTALPAYMENT_ 
from(select
       payment_amount,
	   month(payment_date) as MONTH_,
	   datepart(QUARTER, payment_date) as QUARTER_,
	   (datepart(QUARTER, payment_date) + 1) / 2 AS HALFYEAR_,
	   year(payment_date) as YEAR_
from Payments where payment_status = 'completed') as Buf
group by grouping sets(
(YEAR_, HALFYEAR_, QUARTER_, MONTH_),
(YEAR_, HALFYEAR_, QUARTER_),
(YEAR_, HALFYEAR_), 
(YEAR_))
ORDER BY YEAR_, MONTH_, QUARTER_ , HALFYEAR_ ; 


-- вычисление итогов оплаченных заказов за период
select MONTH_, YEAR_, sum(TOTALSUM_) as TOTALSUM_, sum(PERCENT_IN_ALL_SUM_) as PERCENT_IN_ALL_SUM , PERCENT_COMP_WITH_MAX_  from
(select month(payment_date) as MONTH_,
	   year(payment_date) as YEAR_,
	   sum(payment_amount) as TOTALSUM_,
	   sum(payment_amount) * 100 / sum(sum(payment_amount)) over() as PERCENT_IN_ALL_SUM_,
	   sum(payment_amount) * 100 / max(sum(payment_amount)) over() as PERCENT_COMP_WITH_MAX_
from Payments
where payment_status = 'completed'
group by year(payment_date), month(payment_date)) as Buf
group by grouping sets(
(MONTH_, YEAR_, PERCENT_COMP_WITH_MAX_),
YEAR_);



-- ROW_NUMBER() для разбиения на страницы
declare @PAGE_NUM_ int = 1; 
select * from (select payment_id, tp.name as travel_package, h.name as hotel, p.order_id, pm.payment_method_name, p.payment_status,
ROW_NUMBER() over(order by p.payment_date) as number
from Payments p inner join 
Payment_methods pm on p.payment_method_id = pm.payment_method_id
inner join Orders o on o.order_id = p.order_id
inner join Travel_packages tp on tp.travel_package_id = o.travel_package_id
inner join Hotels h on h.hotel_id = tp.hotel_id) as Buf
where number between (@PAGE_NUM_ - 1) * 20 + 1 and (@PAGE_NUM_ * 20);

select * from Payments;
select * from Payment_methods;
select * from Orders;
select * from Travel_packages;




-- ROW_NUMBER для удаления дубликатов
select * from (select payment_id, tp.name as travel_package, h.name as hotel, p.order_id, pm.payment_method_name, p.payment_status,
ROW_NUMBER() over(partition by tp.name order by tp.name) as number
from Payments p inner join 
Payment_methods pm on p.payment_method_id = pm.payment_method_id
inner join Orders o on o.order_id = p.order_id
inner join Travel_packages tp on tp.travel_package_id = o.travel_package_id
inner join Hotels h on h.hotel_id = tp.hotel_id) as Buf
where number = 1;

with del(payment_id, travel_package, hotel, order_id, payment_method_name, payment_status, number) as
(select * from (select payment_id, tp.name as travel_package, h.name as hotel, p.order_id, pm.payment_method_name, p.payment_status,
ROW_NUMBER() over(partition by tp.name order by tp.name) as number
from Payments p inner join 
Payment_methods pm on p.payment_method_id = pm.payment_method_id
inner join Orders o on o.order_id = p.order_id
inner join Travel_packages tp on tp.travel_package_id = o.travel_package_id
inner join Hotels h on h.hotel_id = tp.hotel_id) as Buf
where number > 1
)
delete from Orders where order_id in (select order_id from del);

select * from Orders;
select * from Travel_packages;

select payment_id, ROW_NUMBER() over(partition by order_id order by payment_id) from Payments;

with pay(payment_id, row_num) as
(
	select payment_id, ROW_NUMBER() over(partition by order_id order by payment_id) from Payments
)
delete from Payments where payment_id in(select payment_id from pay where row_num > 1);


-- Вернуть для каждого клиента – сколько раз посетил 6 самых посещаемых стран
with countCompletedPaymentAmountByCity(LocationNode, TotalPaymentCount) as
	(select location_node, count(payment_amount) from Locations l
	inner join Hotels h on h.location_id = l.location_id
	inner join Travel_packages tp on tp.hotel_id = h.hotel_id
	inner join Orders o on o.travel_package_id = tp.travel_package_id
	inner join Payments p on p.order_id = o.order_id
	where p.payment_status = 'completed' and location_node.GetLevel() = 2
	group by location_node
),
countCompletedPaymentAmountByCountry(LocationNode, Total) as 
	(select TOP 6 * from 
		(select location_node, sum(TotalPaymentCount) as Total
		from Locations l, countCompletedPaymentAmountByCity c
		where c.LocationNode.GetAncestor(1) = l.location_node
		group by location_node) as Buf
	order by Total desc
)
select username, l2.location_name, count(l.location_id) as TotalCount from User_credentials uc 
cross join countCompletedPaymentAmountByCountry cc
left join Locations l2 on l2.location_node = cc.LocationNode
left join Orders o on uc.user_id = o.user_id
left join Travel_packages tp on tp.travel_package_id = o.travel_package_id
left join Payments p on p.order_id = o.order_id and payment_status = 'completed' 
left join Hotels h on h.hotel_id = tp.hotel_id
left join Locations l on l.location_id = h.location_id and l.location_node.GetAncestor(1) = cc.LocationNode
group by username, l2.location_name
order by username, TotalCount desc;



-- Какой туристический пакет был заказан наибольшее количество раз в каждой стране
with allCountOrder(LocationName, TravelPackageName, CountOrder) as
	(select l.location_name, tp.name, count(*) as orderCount
		from Locations l inner join Locations l2 on l2.location_node.GetAncestor(1) = l.location_node
		inner join Hotels h on l2.location_id = h.location_id
		inner join Travel_packages tp on tp.hotel_id = h.hotel_id
		inner join Orders o on o.travel_package_id = tp.travel_package_id
		inner join Payments p on o.order_id = p.order_id and p.payment_status = 'completed'
		group by l.location_name, tp.name
)
select LocationName, TravelPackageName, CountOrder from (
	select *, ROW_NUMBER() over(partition by LocationName order by CountOrder desc) as rowNum
	from allCountOrder)as buf
where rowNum = 1;














