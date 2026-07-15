select * from USER_CREDENTIALS;
select * from ORDERS;
select * from TRAVEL_PACKAGES;

-- доп табличка --
drop table UserTravelPackages;

create table UserTravelPackages(
	username varchar2(50),
	travel_package_name varchar2(50),
	start_date date,
	end_date date,
	price float,
	travel_package_article varchar2(100)
);


-- 1 --
create or replace function getDataAboutUserAndTravelPackages(
    v_start_date date,
    v_end_date date
) return sys_refcursor as
    ref_curs sys_refcursor;
begin
    open ref_curs for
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
	    start_date between v_start_date and v_end_date;
    return ref_curs;
end;


-- 2 --
-- запускаем отдельный файлик в sqlplus @C:\PRBDIP\export.sql

-- 3 --
-- создаем файлик C:\PRBDIP\import_date.ctl
-- далее в cmd sqlldr aw_admin/123321500%@localhost:1521/TA_PDB control=C:\PRBDIP\import_date.ctl
select * from UserTravelPackages;

delete from UserTravelPackages;