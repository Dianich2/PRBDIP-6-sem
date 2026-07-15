select * from USER_CREDENTIALS;
select * from TRAVEL_PACKAGES;

-- create or replace type user_type as object(
--     user_id number,
--     name varchar2(50),
--     surname varchar2(50),
--     username varchar2(50),
--     email varchar2(100),
--     reg_date date
-- );
--
-- create or replace type travel_package_type as object(
--     travel_package_id number,
--     name varchar2(50),
--     start_date date,
--     end_date date,
--     price number(10, 2),
--     article varchar2(100)
-- );


drop table travel_pkg_t;
create table travel_pkg_t of travel_package_type;

drop table users_t;
create table users_t of user_type;

select * from users_t;
select * from travel_pkg_t;



-- 2 --
-- a --
create type travel_pkg_collection as table of TRAVEL_PACKAGE_TYPE;

create type users_with_travel_packages_type as object(
    user_inf USER_TYPE,
    travel_pkg travel_pkg_collection
);

create type users_with_travel_packages_collection as table of users_with_travel_packages_type;


create type travel_pkg_id_collection as table of number;

declare
    user_pkg_col users_with_travel_packages_collection :=
        users_with_travel_packages_collection();
    travel_pkg_col travel_pkg_collection ;
    travel_pkg_id_col travel_pkg_id_collection := travel_pkg_id_collection();
begin
    -- заполнение с помощью bulk collect --
    select users_with_travel_packages_type(
        value(u),
        travel_pkg_collection()
    )
    bulk collect into user_pkg_col
    from users_t u;


    for i in 1..user_pkg_col.COUNT loop
        travel_pkg_col := travel_pkg_collection();
        select TRAVEL_PACKAGE_TYPE(
            tpt.TRAVEL_PACKAGE_ID,
            tpt.NAME,
            tpt.START_DATE,
            tpt.END_DATE,
            tpt.PRICE,
            tpt.ARTICLE
        )
        bulk collect into travel_pkg_col from travel_pkg_t tpt
        inner join ORDERS o on o.TRAVEL_PACKAGE_ID = tpt.Travel_package_id
        where o.USER_ID = user_pkg_col(i).user_inf.user_id;
        user_pkg_col(i).travel_pkg := travel_pkg_col;
    end loop;

    -- вывод содержимого, проверка на пустоту --
    for i in 1..user_pkg_col.count loop
        dbms_output.put_line('User: ' || user_pkg_col(i).user_inf.user_id);
        if user_pkg_col(i).travel_pkg is empty then
            dbms_output.put_line(
                'User ' || user_pkg_col(i).user_inf.user_id || ' has no packages'
            );
        else
            for j in 1..user_pkg_col(i).travel_pkg.count loop
                dbms_output.put_line(
                    '  Package: ' ||
                    user_pkg_col(i).travel_pkg(j).travel_package_id
                );
            end loop;
        end if;
    end loop;

    -- member of --
    if TRAVEL_PACKAGE_TYPE(21, 'default', date'2026-03-15', date'2026-03-22', 1200.0, 'ROM001')
    member of user_pkg_col(1).travel_pkg then
        dbms_output.put_line('Travel_package exists');
    else
        dbms_output.put_line('Travel_package not exists');
    end if;

    -- преобразование к таблице --
    dbms_output.put_line('Packages of user 2:');
    for rec in (
        select *
        from table(user_pkg_col(2).travel_pkg)
    ) loop
        dbms_output.put_line(
            'Package ID: ' || rec.travel_package_id
        );
    end loop;

    -- преобразование к другому типу --
    select travel_package_id bulk collect into travel_pkg_id_col
    from table(user_pkg_col(2).travel_pkg);

    dbms_output.put_line('New collection of travel_pkg_id');
    for i in 1..travel_pkg_id_col.count loop
        dbms_output.put_line(travel_pkg_id_col(i));
    end loop;
end;

select * from users_t;
select * from travel_pkg_t;










