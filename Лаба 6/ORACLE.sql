-- добавление ролей
insert into Roles(role_name, description) values('admin', 'Администратор');
insert into Roles(role_name, description) values('manager', 'Менеджер');
insert into Roles(role_name, description) values('client', 'Клиент');
commit;
select * from Roles;

-- добавление пользователей
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (22,'Anna','Ivanova','1000001','anna1@mail.com','Warsaw', Date'2023-01-10');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'Ivan','Petrov','1000002','ivan2@mail.com','Berlin', Date'2023-02-15');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'Olga','Sidorova','1000003','olga3@mail.com','Paris', Date'2023-03-20');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'John','Smith','1000004','john4@mail.com','London', Date'2023-04-05');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'Maria','Garcia','1000005','maria5@mail.com','Madrid', Date'2023-05-11');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'Luca','Rossi','1000006','luca6@mail.com','Rome', Date'2023-06-18');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'Emma','Brown','1000007','emma7@mail.com','Dublin', Date'2023-07-22');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'Noah','Wilson','1000008','noah8@mail.com','Toronto', Date'2023-08-30');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'Sofia','Martinez','1000009','sofia9@mail.com','Lisbon', Date'2023-09-14');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'Liam','Anderson','1000010','liam10@mail.com','Oslo', Date'2023-10-02');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'Mia','Taylor','1000011','mia11@mail.com','Vienna', Date'2023-11-09');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'Ethan','Thomas','1000012','ethan12@mail.com','Prague', Date'2023-12-12');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'Isabella','Moore','1000013','isabella13@mail.com','Brussels', Date'2024-01-07');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'James','Jackson','1000014','james14@mail.com','Amsterdam', Date'2024-02-16');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'Charlotte','White','1000015','charlotte15@mail.com','Zurich', Date'2024-03-03');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'Benjamin','Harris','1000016','benjamin16@mail.com','Athens', Date'2024-04-21');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'Amelia','Martin','1000017','amelia17@mail.com','Stockholm', Date'2024-05-17');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'Lucas','Thompson','1000018','lucas18@mail.com','Copenhagen', Date'2024-06-09');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'Harper','Lee','1000019','harper19@mail.com','Helsinki', Date'2024-07-28');
insert into Users (role_id, name, surname, phone, email, city, reg_date) values (2,'Daniel','Clark','1000020','daniel20@mail.com','Budapest', Date'2024-08-19');
commit;
select * from Users;

-- добавление учетных данных
insert into User_credentials (user_id, username, password_hash, salt) values (23,'anna1','hash1','salt1');
insert into User_credentials (user_id, username, password_hash, salt) values (24,'ivan2','hash2','salt2');
insert into User_credentials (user_id, username, password_hash, salt) values (25,'olga3','hash3','salt3');
insert into User_credentials (user_id, username, password_hash, salt) values (26, 'john4','hash4','salt4');
insert into User_credentials (user_id, username, password_hash, salt) values (27,'maria5','hash5','salt5');
insert into User_credentials (user_id, username, password_hash, salt) values (28,'luca6','hash6','salt6');
insert into User_credentials (user_id, username, password_hash, salt) values (29,'emma7','hash7','salt7');
insert into User_credentials (user_id, username, password_hash, salt) values (30,'noah8','hash8','salt8');
insert into User_credentials (user_id, username, password_hash, salt) values (31,'sofia9','hash9','salt9');
insert into User_credentials (user_id, username, password_hash, salt) values (32,'liam10','hash10','salt10');
insert into User_credentials (user_id, username, password_hash, salt) values (33,'mia11','hash11','salt11');
insert into User_credentials (user_id, username, password_hash, salt) values (34,'ethan12','hash12','salt12');
insert into User_credentials (user_id, username, password_hash, salt) values (35,'isabella13','hash13','salt13');
insert into User_credentials (user_id, username, password_hash, salt) values (36,'james14','hash14','salt14');
insert into User_credentials (user_id, username, password_hash, salt) values (37,'charlotte15','hash15','salt15');
insert into User_credentials (user_id, username, password_hash, salt) values (38,'benjamin16','hash16','salt16');
insert into User_credentials (user_id, username, password_hash, salt) values (39,'amelia17','hash17','salt17');
insert into User_credentials (user_id, username, password_hash, salt) values (40,'lucas18','hash18','salt18');
insert into User_credentials (user_id, username, password_hash, salt) values (41,'harper19','hash19','salt19');
insert into User_credentials (user_id, username, password_hash, salt) values (42,'daniel20','hash20','salt20');
commit;
select * from User_credentials;

-- добавление стран и городов к ним
insert into Locations (location_name, description, location_type, parent_id) values ('Italy','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('Spain','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('France','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('Germany','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('Portugal','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('Norway','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('Sweden','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('Greece','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('Denmark','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('Finland','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('Austria','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('Switzerland','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('Belgium','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('Netherlands','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('Poland','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('Czech Republic','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('Hungary','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('Ireland','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('United Kingdom','Country in Europe','country', NULL);
insert into Locations (location_name, description, location_type, parent_id) values ('Canada','Country in North America','country', NULL);
commit;
select * from LOCATIONS;

insert into Locations (location_name, description, location_type, parent_id) values ('Rome','Capital of Italy','city', 61);
insert into Locations (location_name, description, location_type, parent_id) values ('Milan','City in Italy','city', 61);

insert into Locations (location_name, description, location_type, parent_id) values ('Madrid','Capital of Spain','city', 62);
insert into Locations (location_name, description, location_type, parent_id) values ('Barcelona','City in Spain','city', 62);

insert into Locations (location_name, description, location_type, parent_id) values ('Paris','Capital of France','city', 63);
insert into Locations (location_name, description, location_type, parent_id) values ('Nice','City in France','city', 63);

insert into Locations (location_name, description, location_type, parent_id) values ('Berlin','Capital of Germany','city', 64);
insert into Locations (location_name, description, location_type, parent_id) values ('Munich','City in Germany','city', 64);

insert into Locations (location_name, description, location_type, parent_id) values ('Lisbon','Capital of Portugal','city', 65);
insert into Locations (location_name, description, location_type, parent_id) values ('Porto','City in Portugal','city', 65);
commit;
select * from Locations order by LOCATION_ID;

-- добавляем отели
insert into Hotels (location_id, name, rating, address, description) values (81,'Rome Grand Hotel',4.5,'Rome Center','Luxury hotel in Rome');
insert into Hotels (location_id, name, rating, address, description) values (82,'Milan Comfort Stay',4.2,'Milan Downtown','Business hotel');
insert into Hotels (location_id, name, rating, address, description) values (83,'Madrid Palace',4.7,'Madrid Center','Premium hotel');
insert into Hotels (location_id, name, rating, address, description) values (84,'Barcelona Beach Resort',4.6,'Barcelona Coast','Beach hotel');
insert into Hotels (location_id, name, rating, address, description) values (85,'Paris Luxury Suites',5,'Paris Center','5 star hotel');
insert into Hotels (location_id, name, rating, address, description) values (86,'Nice Sea View',4.3,'Nice Coast','Sea view hotel');
insert into Hotels (location_id, name, rating, address, description) values (87,'Berlin Central Hotel',4.1,'Berlin Mitte','City hotel');
insert into Hotels (location_id, name, rating, address, description) values (88,'Munich Royal Stay',4.4,'Munich Center','Classic German hotel');
insert into Hotels (location_id, name, rating, address, description) values (89,'Lisbon Ocean Hotel',4.5,'Lisbon Coast','Ocean view');
insert into Hotels (location_id, name, rating, address, description) values (90,'Porto Riverside',4.2,'Porto Center','Riverside hotel');
insert into Hotels (location_id, name, rating, address, description) values (81,'Vienna Classic',4.6,'Vienna Center','Elegant hotel');
insert into Hotels (location_id, name, rating, address, description) values (82,'Zurich Premium',4.8,'Zurich Center','Luxury stay');
insert into Hotels (location_id, name, rating, address, description) values (83,'Brussels Comfort',4.0,'Brussels Center','Comfort hotel');
insert into Hotels (location_id, name, rating, address, description) values (84,'Amsterdam Canal View',4.7,'Amsterdam Center','Canal hotel');
insert into Hotels (location_id, name, rating, address, description) values (85,'Warsaw Business Hotel',4.1,'Warsaw Center','Business hotel');
insert into Hotels (location_id, name, rating, address, description) values (86,'Prague Castle Stay',4.4,'Prague Center','Historical hotel');
insert into Hotels (location_id, name, rating, address, description) values (87,'Budapest Danube Hotel',4.3,'Budapest Center','Danube view');
insert into Hotels (location_id, name, rating, address, description) values (88,'Dublin Green Park',4.2,'Dublin Center','Cozy hotel');
insert into Hotels (location_id, name, rating, address, description) values (89,'London Royal Palace',4.9,'London Central','Royal luxury');
insert into Hotels (location_id, name, rating, address, description) values (90,'Toronto Lake Hotel',4.5,'Toronto Downtown','Lakefront hotel');
commit;
select * from Hotels;

-- добавляем путевки
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (21,'Rome Spring 2023', Date'2023-03-01', Date'2023-03-10',1200,'ROM001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (22,'Milan Summer 2023', Date'2023-07-05', Date'2023-07-15',1400,'MIL001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (23,'Madrid Autumn 2023', Date'2023-10-01', Date'2023-10-08',1100,'MAD001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (24,'Barcelona Beach 2023', Date'2023-08-01', Date'2023-08-12',1600,'BAR001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (25,'Paris Luxury 2024', Date'2024-04-01', Date'2024-04-10',2000,'PAR001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (26,'Nice Weekend 2024', Date'2024-06-01', Date'2024-06-05',900,'NIC001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (27,'Berlin Tour 2024', Date'2024-05-01', Date'2024-05-07',1000,'BER001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (28,'Munich Oktoberfest', Date'2024-09-20', Date'2024-09-30',1700,'MUN001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (29,'Lisbon Holiday', Date'2024-07-01', Date'2024-07-10',1300,'LIS001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (30,'Porto Wine Trip', Date'2024-10-01', Date'2024-10-06',1150,'POR001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (31,'Vienna Classic', Date'2025-01-10', Date'2025-01-18',1500,'VIE001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (32,'Zurich Snow', Date'2025-02-01', Date'2025-02-08',2100,'ZUR001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (33,'Brussels Weekend', Date'2025-03-01', Date'2025-03-05',850,'BRU001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (34,'Amsterdam Spring', Date'2025-04-01', Date'2025-04-09',1450,'AMS001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (35,'Warsaw City Tour', Date'2025-05-01', Date'2025-05-07',950,'WAR001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (36,'Prague Castle Tour', Date'2023-11-01', Date'2023-11-08',1200,'PRA001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (37,'Budapest Spa Trip', Date'2024-03-15', Date'2024-03-22',1250,'BUD001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (38,'Dublin Adventure', Date'2024-08-15', Date'2024-08-25',1550,'DUB001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (39,'London Royal Tour', Date'2023-12-01', Date'2023-12-10',2200,'LON001');
insert into Travel_packages (hotel_id,name,start_date,end_date,price,article) values (40,'Toronto Experience', Date'2024-09-01', Date'2024-09-12',2300,'TOR001');
commit;
select * from Travel_packages;

-- добавляем заказы
insert into Orders (user_id, travel_package_id, status) values (23,21,'confirmed');
insert into Orders (user_id, travel_package_id, status) values (24,22,'delivered');
insert into Orders (user_id, travel_package_id, status) values (25,23,'created');
insert into Orders (user_id, travel_package_id, status) values (26,24,'confirmed');
insert into Orders (user_id, travel_package_id, status) values (27,25,'delivered');
insert into Orders (user_id, travel_package_id, status) values (28,26,'cancelled');
insert into Orders (user_id, travel_package_id, status) values (29,27,'confirmed');
insert into Orders (user_id, travel_package_id, status) values (30,28,'sent');
insert into Orders (user_id, travel_package_id, status) values (31,29,'delivered');
insert into Orders (user_id, travel_package_id, status) values (32,30,'confirmed');
insert into Orders (user_id, travel_package_id, status) values (33,31,'created');
insert into Orders (user_id, travel_package_id, status) values (34,32,'confirmed');
insert into Orders (user_id, travel_package_id, status) values (35,33,'delivered');
insert into Orders (user_id, travel_package_id, status) values (36,34,'confirmed');
insert into Orders (user_id, travel_package_id, status) values (37,35,'sent');
insert into Orders (user_id, travel_package_id, status) values (38,36,'delivered');
insert into Orders (user_id, travel_package_id, status) values (39,37,'confirmed');
insert into Orders (user_id, travel_package_id, status) values (40,38,'delivered');
insert into Orders (user_id, travel_package_id, status) values (41,39,'sent');
insert into Orders (user_id, travel_package_id, status) values (42,40,'confirmed');
insert into Orders (user_id, travel_package_id, status) values (23,25,'delivered');
insert into Orders (user_id, travel_package_id, status) values (24,27,'confirmed');
insert into Orders (user_id, travel_package_id, status) values (25,29,'sent');
insert into Orders (user_id, travel_package_id, status) values (26,31,'delivered');
insert into Orders (user_id, travel_package_id, status) values (27,33,'confirmed');
insert into Orders (user_id, travel_package_id, status) values (28,35,'cancelled');
insert into Orders (user_id, travel_package_id, status) values (29,37,'confirmed');
insert into Orders (user_id, travel_package_id, status) values (30,39,'delivered');
insert into Orders (user_id, travel_package_id, status) values (31,31,'sent');
insert into Orders (user_id, travel_package_id, status) values (32,22,'confirmed');
insert into Orders (user_id, travel_package_id, status) values (33,32,'delivered');
insert into Orders (user_id, travel_package_id, status) values (34,24,'confirmed');
insert into Orders (user_id, travel_package_id, status) values (35,26,'sent');
insert into Orders (user_id, travel_package_id, status) values (36,28,'delivered');
insert into Orders (user_id, travel_package_id, status) values (37,40,'confirmed');
insert into Orders (user_id, travel_package_id, status) values (38,39,'sent');
insert into Orders (user_id, travel_package_id, status) values (39,34,'delivered');
insert into Orders (user_id, travel_package_id, status) values (40,26,'confirmed');
insert into Orders (user_id, travel_package_id, status) values (41,28,'sent');
insert into Orders (user_id, travel_package_id, status) values (42,40,'delivered');
commit;

select * from User_credentials;
select * from Travel_packages;
select * from Orders;

-- добавляем оплаты
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (21,1,1200,'completed', Date'2025-01-10');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (22,1,980,'completed', Date'2025-01-12');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (23,1,1500,'pending', Date'2025-01-15');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (24,1,760,'completed', Date'2025-01-18');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (25,1,2100,'completed', Date'2025-01-20');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (26,1,1340,'failed', Date'2025-01-22');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (27,1,890,'completed', Date'2025-01-25');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (28,1,1750,'completed', Date'2025-01-28');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (29,1,640,'completed', Date'2025-02-01');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (30,1,2300,'pending', Date'2025-02-03');

insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (31,1,1420,'completed', Date'2025-02-05');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (32,1,1180,'completed', Date'2025-02-08');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (33,1,990,'completed', Date'2025-02-10');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (34,1,1670,'completed', Date'2025-02-12');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (35,1,2450,'pending', Date'2025-02-15');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (36,1,870,'completed', Date'2025-02-18');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (37,1,1320,'completed', Date'2025-02-20');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (38,1,1540,'cancelled', Date'2025-02-22');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (39,1,1780,'completed', Date'2025-02-25');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (40,1,920,'completed', Date'2025-02-28');

insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (41,1,1600,'completed', Date'2025-03-02');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (42,1,1100,'completed', Date'2025-03-05');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (43,1,1490,'pending', Date'2025-03-07');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (44,1,980,'completed', Date'2025-03-10');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (45,1,2150,'completed', Date'2025-03-12');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (46,1,1350,'completed', Date'2025-03-15');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (47,1,840,'completed', Date'2025-03-18');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (48,1,1920,'failed', Date'2025-03-20');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (49,1,1280,'completed', Date'2025-03-22');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (50,1,1760,'completed', Date'2025-03-25');

insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (51,1,1430,'completed', Date'2025-03-28');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (52,1,990,'completed', Date'2025-04-01');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (53,1,1680,'pending', Date'2025-04-03');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (54,1,1570,'completed', Date'2025-04-05');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (55,1,2020,'completed', Date'2025-04-08');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (56,1,870,'completed', Date'2025-04-10');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (57,1,1490,'cancelled', Date'2025-04-12');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (58,1,1850,'completed', Date'2025-04-15');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (59,1,2390,'completed', Date'2025-04-18');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (60,1,910,'completed', Date'2025-04-20');

insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (21,1,600,'completed', Date'2025-04-22');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (22,1,490,'completed', Date'2025-04-23');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (23,1,750,'completed', Date'2025-04-24');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (24,1,380,'completed', Date'2025-04-25');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (25,1,1050,'completed', Date'2025-04-26');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (26,1,670,'pending', Date'2025-04-27');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (27,1,445,'completed', Date'2025-04-28');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (28,1,875,'completed', Date'2025-04-29');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (29,1,320,'completed', Date'2025-04-30');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (30,1,1150,'completed', Date'2025-05-01');

insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (31,1,710,'completed', Date'2025-05-02');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (32,1,590,'cancelled', Date'2025-05-03');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (33,1,495,'completed', Date'2025-05-04');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (34,1,835,'completed', Date'2025-05-05');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (35,1,1225,'completed', Date'2025-05-06');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (36,1,435,'completed', Date'2025-05-07');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (37,1,660,'completed', Date'2025-05-08');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (38,1,770,'pending', Date'2025-05-09');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (39,1,890,'completed', Date'2025-05-10');
insert into Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date) values (40,1,460,'completed', Date'2025-05-11');
commit;

select * from PAYMENTS;







-- Вычисление общей суммы оплаченных заказов помесячно, поквартально, за полугодие и за год
select MONTH_, QUARTER_, HALFYEAR_, YEAR_,
sum(payment_amount) as TOTALPAYMENT_
from(select
       payment_amount,
	   EXTRACT(MONTH from payment_date) as MONTH_,
	   to_char(payment_date, 'Q') as QUARTER_,
	   trunc((to_number(to_char(payment_date, 'Q')) + 1) / 2) AS HALFYEAR_,
	   EXTRACT(YEAR from payment_date) as YEAR_
from Payments where payment_status = 'completed') Buf
group by grouping sets(
(YEAR_, HALFYEAR_, QUARTER_, MONTH_),
(YEAR_, HALFYEAR_, QUARTER_),
(YEAR_, HALFYEAR_),
(YEAR_))
ORDER BY YEAR_, MONTH_, QUARTER_ , HALFYEAR_;


-- вычисление итогов оплаченных заказов за период
select MONTH_, YEAR_, sum(TOTALSUM_) as TOTALSUM_, sum(PERCENT_IN_ALL_SUM_) as PERCENT_IN_ALL_SUM , PERCENT_COMP_WITH_MAX_  from
(select EXTRACT(MONTH from payment_date) as MONTH_,
	   EXTRACT(YEAR from payment_date) as YEAR_,
	   sum(payment_amount) as TOTALSUM_,
	   ROUND(sum(payment_amount) * 100 / sum(sum(payment_amount)) over(), 1) as PERCENT_IN_ALL_SUM_,
	   ROUND(sum(payment_amount) * 100 / max(sum(payment_amount)) over(), 1) as PERCENT_COMP_WITH_MAX_
from Payments
where payment_status = 'completed'
group by EXTRACT(YEAR from payment_date), EXTRACT(MONTH from payment_date)) Buf
group by grouping sets(
(MONTH_, YEAR_, PERCENT_COMP_WITH_MAX_),
YEAR_);


-- Вернуть для каждого клиента – сколько раз посетил 6 самых посещаемых стран
with countCompletedPaymentAmountByCountry(LocationId, TotalPaymentCount) as
	(select l.parent_id, count(payment_amount) Total from Locations l
	inner join Hotels h on h.location_id = l.location_id
	inner join Travel_packages tp on tp.hotel_id = h.hotel_id
	inner join Orders o on o.travel_package_id = tp.travel_package_id
	inner join Payments p on p.order_id = o.order_id
	where p.payment_status = 'completed' and parent_id is not NULL
	group by l.parent_id
    order by Total desc
    fetch first 6 rows only
)
select username, l2.location_name, count(l.location_id) as TotalCount from User_credentials uc
cross join countCompletedPaymentAmountByCountry cc
left join Locations l2 on l2.location_id = cc.LocationId
left join Orders o on uc.user_id = o.user_id
left join Travel_packages tp on tp.travel_package_id = o.travel_package_id
left join Payments p on p.order_id = o.order_id and payment_status = 'completed'
left join Hotels h on h.hotel_id = tp.hotel_id
left join Locations l on l.location_id = h.location_id and l.parent_id = cc.LocationId
group by username, l2.location_name
order by username, TotalCount desc;


-- Какой туристический пакет был заказан наибольшее количество раз в каждой стране
with allCountOrder(LocationName, TravelPackageName, CountOrder) as
	(select l.location_name, tp.name, count(*) as orderCount
		from Locations l inner join Locations l2 on l2.parent_id = l.location_id
		inner join Hotels h on l2.location_id = h.location_id
		inner join Travel_packages tp on tp.hotel_id = h.hotel_id
		inner join Orders o on o.travel_package_id = tp.travel_package_id
		inner join Payments p on o.order_id = p.order_id and p.payment_status = 'completed'
		group by l.location_name, tp.name
)
select LocationName, TravelPackageName, CountOrder, R from (
	select LocationName, TravelPackageName, CountOrder , ROW_NUMBER() over (partition by LocationName order by CountOrder desc) R
	from allCountOrder) Buf
where R = 1