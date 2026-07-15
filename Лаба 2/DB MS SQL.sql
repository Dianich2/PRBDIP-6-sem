create database Travel_agency
on primary(
name=N'TRAVEL_AGENCY.mdf',
filename=N'C:\ФИТ\Лабораторные работы\6 сем\ПРБДИП\Лаба 2\TRAVEL_AGENCY.mdf', 
size=10240Kb, 
maxsize=1Gb, 
filegrowth=1024Kb);

use Travel_agency

create table Roles(
	role_id int identity(1, 1) primary key,
	role_name varchar(15) not null unique,
	description varchar(1000)
);

create table Users(
	user_id int identity(1, 1) primary key,
	role_id int not null foreign key references Roles(role_id),
	name varchar(50) not null,
	surname varchar(50) not null,
	phone varchar(15),
	email varchar(100) not null unique,
	city varchar(100),
	image varchar(1000),
	reg_date datetime not null,
	is_deleted bit default 0 check(is_deleted in (0, 1)) not null
);

create table User_profile_locks(
	lock_id int identity(1, 1) primary key,
	lock_date datetime not null,
	unlock_date datetime,
	lock_reason varchar(500) not null,
	lock_user_id int not null,
	lock_status varchar(20) not null check(lock_status in('lock', 'end lock'))
);

create table User_credentials(
	user_id int primary key foreign key references Users(user_id),
	username varchar(50) not null unique,
	password_hash varchar(256) not null,
	salt varchar(128) not null,
	is_profile_lock bit not null default 0 check(is_profile_lock in(0, 1)),
	lock_id int foreign key references User_profile_locks(lock_id)
);

create table Documents(
	document_id int identity(1, 1) primary key,
	user_id int foreign key references User_credentials(user_id),
	passport_number varchar(20) not null,
	expire_date date not null
);

create table Locations(
	location_id int identity(1, 1) primary key,
	location_name varchar(100) not null,
	description varchar(1000),
	location_type varchar(50) not null,
	location_node hierarchyid not null
);

create table Hotels(
	hotel_id int identity(1, 1) primary key,
	location_id int foreign key references Locations(location_id),
	name varchar(100) not null unique,
	rating float not null default 0 check(rating between 0 and 5),
	address varchar(200) not null,
	description varchar(2000)
);

create table Services(
	service_id int identity(1, 1) primary key,
	hotel_id int foreign key references Hotels(hotel_id),
	description varchar(1000),
	name varchar(50) not null
);

create table Travel_packages(
	travel_package_id int identity(1, 1) primary key,
	hotel_id int foreign key references Hotels(hotel_id),
	description varchar(2000),
	name varchar(50) not null,
	start_date datetime not null,
	end_date datetime not null,
	price float not null,
	article varchar(100) not null unique
);

create table Discounts(
	discount_id int identity(1, 1) primary key,
	travel_package_id int foreign key references Travel_packages(travel_package_id),
	value float not null,
	start_date datetime not null,
	end_date datetime not null
);

create table Hotel_reviews(
	hotel_review_id int identity(1, 1) primary key,
	user_id int foreign key references User_credentials(user_id),
	hotel_id int foreign key references Hotels(hotel_id),
	rating float not null default 0 check(rating between 0 and 5),
	comments varchar(2000) not null,
	review_date datetime not null
);

create table Favorites(
	favorite_record_id int identity(1, 1) primary key,
	user_id int foreign key references User_credentials(user_id),
	travel_package_id int foreign key references Travel_packages(travel_package_id),
	add_record_date datetime not null
);

create table Orders(
	order_id int identity(1, 1) primary key,
	user_id int foreign key references User_credentials(user_id),
	travel_package_id int foreign key references Travel_packages(travel_package_id),
	status varchar(50) check (upper(status) in ('created', 'confirmed', 'sent', 'delivered', 'cancelled'))
);

create table Log_change_order_status(
	log_change_order_status_id int identity(1, 1) primary key,
	order_id int foreign key references Orders(order_id),
	change_date datetime not null,
	previous_status varchar(50) check(Upper(previous_status) in('created', 'confirmed', 'sent')) not null,
	new_status varchar(50) check(Upper(new_status) in('confirmed', 'sent', 'delivered', 'cancelled')) not null,
);

create table Payment_methods(
	payment_method_id int identity(1, 1) primary key,
	payment_method_name varchar(50) not null,
	description varchar(200),
	is_active bit not null default 1 check(is_active in (0, 1))
);

create table Payments(
	payment_id int identity(1, 1) primary key,
	order_id int foreign key references Orders(order_id),
	payment_method_id int foreign key references Payment_methods(payment_method_id),
	payment_amount float not null check(payment_amount > 0),
	payment_status varchar(20) default 'pending' check (upper(payment_status) in ('pending', 'completed', 'failed', 'cancelled')) not null,
	payment_date date
);


-- ИНДЕКСЫ
create index idx_user_email on users (email);
create index idx_user_name_surname on users (name, surname);

create index idx_location_name on locations (location_name);

create index idx_user_credential_username on user_credentials (username);

create index idx_user_profile_lock_user on user_profile_locks (lock_user_id);

create index idx_hotel_name on hotels (name);
create index idx_hotel_rating on hotels (rating);

create index idx_discount_value on discounts (value);

create index idx_travel_package_name on travel_packages (name);
create index idx_travel_package_price on travel_packages (price);

create index idx_favorite_user on favorites (user_id);
create index idx_favorite_travel_package on favorites (travel_package_id);

create index idx_order_user on orders (user_id);
create index idx_order_travel_package on orders (travel_package_id);

create index idx_payment_order on payments (order_id);
create index idx_payment_payment_method on payments (payment_method_id)

create index idx_log_change_order_status_order on log_change_order_status (order_id);

-- Представление

create view v_favorites as select u.user_id, u.username, 
t.name, t.description, t.start_date, t.end_date, 
f.add_record_date from User_credentials u
inner join Favorites f on u.user_id = f.user_id 
inner join Travel_packages t on f.travel_package_id = t.travel_package_id; 

select * from v_favorites;

-- Последовательность

create sequence seq_art as int
start with 1
increment by 1
minvalue 1;

-- Функции

--- 1 ---

create function hash_password(
	@password varchar(100), 
	@salt varchar(20) 
) returns varchar(256) as begin 
	declare @hash_binary varbinary(64),
	@hash_string varchar(256)
	set @hash_binary = hashbytes('sha2_512', @password + @salt);
	set @hash_string = convert(varchar(256), @hash_binary, 2); 
	return @hash_string;
end;

--- 2 ---
create function article_gen(@cur_seq_num int)
returns varchar(100) as
begin
	declare @article varchar(100) = 'art-' + cast(@cur_seq_num as varchar);
	return @article;
end

--- 3 ---
create function check_price(@price float)
returns bit as
begin
	if @price > 0
		return 1;
	return 0;
end

--- 4 ---
create function get_top_hotels(@count int, @country varchar(100))
returns table as
return(
	select top (@count)
	h.hotel_id,
	h.name,
	h.rating
	from Hotels h inner join Locations l
	on h.location_id = l.location_id
	where location_name = @country
	order by rating desc
)

--- 5 ---
create function get_travel_package_duration(@travel_package_id int) 
returns int as 
begin 
	declare @days int; 
	select @days = datediff(day, start_date, end_date) 
	from travel_packages where 
	travel_package_id = @travel_package_id; 
	return isnull(@days, 0); 
end


-- Процедуры

--- 1 ---
create procedure update_order_status(
    @v_order_id int,
    @v_new_status varchar(50)  
) as begin
    declare @v_old_status varchar(50),
    @v_new_status_lower varchar(50) = lower(@v_new_status),
    @v_new_status_upper varchar(50) = UPPER(@v_new_status),
    @v_old_status_upper varchar(50),
    @v_has_completed_payments int = 0,
	@v_buf_order_id int = 0

	begin try
		select @v_buf_order_id = o.order_id from Orders o where order_id = @v_order_id;

		if @v_buf_order_id = 0 
		begin
			THROW 51000, 'Заказа с заданным id не существует', 1;
		end

		select @v_old_status = status from orders where order_id = @v_order_id;
		set @v_old_status_upper = UPPER(@v_old_status);

		if @v_old_status_upper = @v_new_status_upper
		    return;

        if @v_old_status_upper = 'CREATED'
            IF @v_new_status_upper NOT IN ('CONFIRMED', 'CANCELLED')
				THROW 51000, 'Недопустимый переход: с CREATED можно только на CONFIRMED или CANCELLED.', 1;
        else if @v_old_status_upper ='CONFIRMED'
            IF @v_new_status_upper NOT IN ('SENT', 'CANCELLED')
                THROW 51000, 'Недопустимый переход: с CONFIRMED можно только на SENT или CANCELLED.', 1;
        else if @v_old_status_upper = 'SENT'
            IF @v_new_status_upper NOT IN ('DELIVERED', 'CANCELLED')
                THROW 51000, 'Недопустимый переход: с SENT можно только на DELIVERED или CANCELLED.', 1;
        else if @v_old_status_upper = 'DELIVERED'
            THROW 51000, 'Невозможно изменить статус. Заказ уже доставлен.', 1;
        else if @v_old_status_upper = 'CANCELLED'
            THROW 51000, 'Невозможно изменить статус. Заказ уже отменен.', 1;
        else
            THROW 51000, 'Неверный или неизвестный текущий статус заказа.', 1;

     if @v_new_status_upper = 'CONFIRMED'
	 begin
        select @v_has_completed_payments = count(*)
        from payments
        where order_id = @v_order_id and UPPER(payment_status) = 'COMPLETED';

        if @v_has_completed_payments = 0
            THROW 51000, 'Нельзя подтвердить заказ без успешной оплаты (статус COMPLETED)!', 1;
     end

    update orders set status = @v_new_status_lower where order_id = @v_order_id;

end try
begin catch
	print ERROR_MESSAGE();
end catch
end;


--- 2 ---
create procedure salt_gen(
	@res varchar(20) out
)
as begin
	declare @chars varchar(100) = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'

	declare @charLength int = len(@chars);
    set @res = '';

    while len(@res) < 20
    begin
        set @res = @res + substring(@chars, cast((rand() * @charLength) + 1 as int), 1);
    end
end

--- 3 ---
create procedure registration(
	@role_name varchar(15),
	@name varchar(50) = null,
	@surname varchar(50) = null,
	@username varchar(50) = null,
	@password varchar(100) = null,
	@phone varchar(15) = null,
	@email varchar(100) = null,
	@city varchar(100) = null,
	@image varchar(1000) = null
) as begin
begin try
	declare @role_id int = 0, 
	@password_hash varchar(256),
	@salt varchar(20),
	@username_buf varchar(100),
	@user_id int

	select @role_id = role_id from Roles where role_name = lower(@role_name);
	if @role_id = 0
		THROW 51000, 'Роли с таким названием не существует', 1;

	if @name is null or @surname is null or @username is null or @password is null or @email is null
		THROW 51000, 'Обязательные поля должны быть заполнены', 1;

	select @username_buf = username from User_credentials where username = @username;

	if @username_buf is not null
		THROW 51000, 'Пользователь с таким username уже существует', 1;

	exec salt_gen @res = @salt output;
	set @password_hash = dbo.hash_password(@password, @salt);

	insert into Users(role_id, name, surname, phone, email, city,
	image, reg_date, is_deleted) 
	values(@role_id, @name, @surname, @phone, @email,
	@city, @image, GETDATE(), 0);

	set @user_id = (select top(1) user_id from Users order by user_id desc);

	insert into User_credentials(user_id, username, password_hash, salt,
	is_profile_lock, lock_id)
	values(@user_id, @username, @password_hash, @salt, 0, null)
end try
begin catch
	print ERROR_MESSAGE();
end catch
end



--- 4 ---
create procedure change_password(
	@user_id int,
	@old_password varchar(100),
	@new_password varchar(100)
) as begin
begin try
	declare @buf_password_hash varchar(256),
	@buf_password_hash_in_table varchar(256),
	@buf_user_id int = null,
	@buf_salt varchar(20)

	select @buf_user_id = user_id from User_credentials where user_id = @user_id;
	if @buf_user_id is null
		THROW 51000, 'Пользователя с таким id не существует', 1;
	select @buf_salt = salt from User_credentials where user_id = @user_id;

	select @buf_password_hash_in_table = password_hash from User_credentials where user_id = @user_id;
	exec @buf_password_hash = hash_password @old_password, @buf_salt;

	if @buf_password_hash != @buf_password_hash_in_table
		THROW 51000, 'Неверный пароль', 1;

	exec @buf_password_hash = hash_password @new_password, @buf_salt;

	update User_credentials set password_hash = @buf_password_hash where user_id = @user_id;
end try
begin catch
	print ERROR_MESSAGE();
end catch
end

--- 5 ---
create procedure user_log (@username varchar(100), @password varchar(100))
as begin
begin try
	declare @buf_user_id int  = null,
	@buf_password_hash varchar(256),
	@buf_password_hash_in_table varchar(256),
	@buf_salt varchar(20)

	select @buf_user_id = user_id from User_credentials where username = @username;
	if @buf_user_id is null
		THROW 51000, 'Пользователя с таким username не существует', 1;

	select @buf_salt = salt from User_credentials where user_id = @buf_user_id;
	exec @buf_password_hash = hash_password @password, @buf_salt;
	
	select @buf_password_hash_in_table = password_hash from User_credentials where user_id = @buf_user_id;
	
	if @buf_password_hash != @buf_password_hash_in_table
		THROW 51000, 'Неверный логин или пароль', 1;
	else
		print 'Вы успешно вошли в систему';
end try
begin catch
	print ERROR_MESSAGE();
end catch
end
go




--- Заполнение необходимых данных и тестирование

-- Функции
-- hash_password
declare @password varchar = 'password', 
@salt varchar = 'salt',
@password_hash varchar(256)

exec @password_hash = hash_password @password, @salt;
print @password_hash;
go

-- article_gen
declare @article varchar(100) = '',
@seq_num int = next value for seq_art;
exec @article = article_gen @seq_num;
print @article;
go

-- check_price
declare @price float = 22.22,
@is_correct bit = 0
exec @is_correct = check_price @price;
if @is_correct = 1
	print 'Корректная цена'
else
	print 'Некорректная цена'
go

-- get_top_hotels
insert into Locations (location_name, description, location_type, location_node)
values 
('Турция', 'Солнечная страна', 'Country', hierarchyid::Parse('/1/')),
('Анталья', 'Курортный город', 'City', hierarchyid::Parse('/1/1/')),
('Египет', 'Страна пирамид', 'Country', hierarchyid::Parse('/2/')),
('Хургада', 'Красное море', 'City', hierarchyid::Parse('/2/1/'));

insert into Hotels (location_id, name, rating, address, description)
values
(2, 'Rixos Downtown', 4.8, 'Antalya Beach', 'Прекрасный отель в центре'),
(2, 'Akra Hotel', 4.5, 'Lara St.', 'Вид на море'),
(2, 'Antalya Soul Hostel', 2.1, 'Old Town', 'Дешево и сердито'),
(4, 'Hilton Hurghada', 4.9, 'Red Sea Coast', 'Люкс отдых'),
(4, 'Pyramids View', 3.8, 'Street 10', 'Средний отель');

select * from get_top_hotels(2, 'Анталья');

select * from get_top_hotels(1, 'Хургада');
go

-- get_travel_package_duration
insert into Travel_packages (hotel_id, name, description, start_date, end_date, price, article)
values (2, 'Стандарт в Турцию', '7 ночей', '2026-06-01', '2026-06-08', 50000, 'art-101')

declare @duration int;
exec @duration = get_travel_package_duration 1;
print @duration;
go



-- Процедуры
-- registration
insert into Roles (role_name, description) values ('client', 'Зарегистрированный пользователь');

exec registration 'client', 'Ivan', 'Ivanov', 'Vanek', '222',
'+375292602834', 'vanek@gmail.com', 'Gorki', null;

select * from Users;
select * from User_credentials;

-- user_log
exec user_log 'Vanek', '222';
exec user_log 'Vanek', '2222';

-- change_password
exec change_password 3, '222', '2222'

-- salt_gen
declare @salt varchar(20)
exec salt_gen @salt output
print @salt;

-- update_order_status
insert into Payment_methods (payment_method_name, is_active) 
values ('Кредитная карта', 1);

insert into Orders (user_id, travel_package_id, status)
values (3, 1, 'created');

insert Payments (order_id, payment_method_id, payment_amount, payment_status, payment_date)
values (3, 1, 50000, 'pending', GETDATE());

select * from Payment_methods;
select * from Orders;
select * from Payments;

exec update_order_status 3, 'confirmed';
update Payments set payment_status = 'completed' where order_id = 3;






--Триггер
create trigger tr_log_order_status_change on Orders
after update as
begin
	if update(status)
	begin
        insert into Log_change_order_status (order_id, 
        change_date, previous_status, new_status)
        select d.order_id, GETDATE(), d.status, i.status 
        from inserted i
        join deleted d on i.order_id = d.order_id
        where i.status != d.status;
    end
end

update Orders set status = 'sent' where order_id = 3;
select * from Orders;
select * from Log_change_order_status;