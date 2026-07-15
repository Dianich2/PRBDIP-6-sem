use Travel_agency;

select * from User_credentials;
select * from Orders;
select * from Travel_packages;

-- доп табличка --
drop table UserTravelPackages;

create table UserTravelPackages(
	username varchar(50),
	travel_package_name varchar(50),
	start_date datetime,
	end_date datetime,
	price float,
	travel_package_article varchar(100)
);

-- 1 --
drop function getDataAboutUserAndTravelPackages;
create function getDataAboutUserAndTravelPackages(
	@startDate date,
	@endDate date
)
returns table as
return(
	select uc.username, 
	       tp.name, 
		   tp.start_date, 
		   tp.end_date,
		   tp.price,
		   tp.article
	from User_credentials uc inner join
	Orders o on uc.user_id = o.user_id inner join
	Travel_packages tp on tp.travel_package_id = o.travel_package_id
	where o.status = 'delivered' and
	start_date between @startDate and @endDate
);

-- Экспорт делаем с помощью мастера. Там кликаем на БД ПКМ и выбираем задачи->Экспортировать данные
-- у нас источник данных это будет Microsoft OLE DB Driver for SQL Server
-- потом там все настраиваем нужное
-- ну и после этого, котогда будем выбирать откуда данные, то выбираем запросом
-- там напишем обращение к нашей функции
-- select * from dbo.getDataAboutUserAndTravelPackages('2024-01-01', '2024-12-01')


-- Импорт в новую табличку, созданную выше
select * from UserTravelPackages;
delete from UserTravelPackages;

--Тут инструкция очень похожая, но только теперь импорт, 
--ну и там на этапе сопоставления нужно смотреть, чтобы все было четко
-- ну и теперь источником будет файлик, а целью табличка наша новая




