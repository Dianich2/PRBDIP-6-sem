use Travel_agency;
-- 1 --
drop table reports;
create table reports(
	id int identity(1,1) primary key,
	col_xml xml
);

select * from User_credentials;
select * from Orders;
select * from Travel_packages;


-- 2 --
drop procedure getDataForXML;
create procedure getDataForXML(@res xml output) as 
begin
	with AllCountAndTotalSumUserTravelPackage(
		user_id, tp_total_price, tp_total_count
	) as 
	(select uc.user_id, 
	       cast(sum(tp.price) as decimal(10,2)) as tp_price,
		   COUNT(tp.travel_package_id) as tp_count
	from User_credentials uc inner join
	Orders o on uc.user_id = o.user_id inner join
	Travel_packages tp on tp.travel_package_id = o.travel_package_id
	where o.status = 'delivered'
	group by uc.user_id
	)

	select @res = (
	select GETDATE() as '@cur_date', 
	(
		select 
			username as '@name',
			(
				select tp1.name as '@name',
				       tp1.article as '@article',
					   cast(tp1.price as decimal(10,2)) as '@price'
				from Travel_packages tp1 inner join 
				Orders o1 on tp1.travel_package_id = o1.travel_package_id
				where o1.user_id = uc.user_id and o1.status = 'delivered'
				for xml path('Travel_Package'), type
			) as 'Travel_Packages',
			(
				select autp.tp_total_count as total_count,
					   autp.tp_total_price as total_price
				from AllCountAndTotalSumUserTravelPackage autp
				where autp.user_id = uc.user_id
				for xml path('Summary'), type
			)
		from User_credentials uc
		where exists(
			select 1 from Orders o2
			where o2.user_id = uc.user_id
			and o2.status = 'delivered'
		)
		for xml path('User'),type)
	for xml path('Report')
	)
end;

-- 3 --
drop procedure insertXMLData;
create procedure insertXMLData as 
begin
	declare @xml xml;
    exec getDataForXML @xml output;
    insert into reports(col_xml)
    values (@xml);
end

select * from reports;

exec insertXMLData;

-- 4 --
create primary xml index index_col_xml on reports(col_xml);

select * from sys.xml_indexes where object_id = OBJECT_ID('reports');

-- 5 --
drop procedure getUserTravelPackages;
create procedure getUserTravelPackages(
	@username varchar(50)
) as
begin
	select col_xml.query('/Report/User[@name=sql:variable("@username")]')
	from reports r
	for xml path('');
end

exec getUserTravelPackages @username='anna1';