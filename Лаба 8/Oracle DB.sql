create or replace type user_type as object(
    user_id number,
    name varchar2(50),
    surname varchar2(50),
    username varchar2(50),
    email varchar2(100),
    reg_date date,
    constructor function user_type(
        p_user_id number,
        p_username varchar2,
        p_email varchar2
    ) return self as result,

    member function get_full_name return varchar2 deterministic ,
    member procedure change_name(new_name varchar2),
    --map member function get_reg_date return date
    order member function compare(user user_type) return integer deterministic
);

create or replace type body user_type as
    constructor function user_type(
        p_user_id number,
        p_username varchar2,
        p_email varchar2
    ) return self as result is
    begin
        self.user_id := p_user_id;
        self.name := 'default';
        self.surname := 'default';
        self.username := p_username;
        self.email := p_email;
        self.reg_date := current_date;
        return;
    end;

    member function get_full_name return varchar2 deterministic is
    begin
        return (name || ' ' || surname);
    end;

    member procedure change_name(new_name varchar2) is
    begin
        self.name := new_name;
    end;

--     map member function get_reg_date return date is
--     begin
--         return reg_date;
--     end;

    order member function compare(user user_type) return integer deterministic is
    begin
        if reg_date < user.reg_date then
            return 1;
        elsif reg_date > user.reg_date then
            return -1;
        else
            return 0;
        end if;
    end;
end;

-- создаем табличку
drop table users_t;
create table users_t of user_type;


-- проверка конструктора
insert into users_t values (user_type(1, 'test1', 'test1'));
insert into users_t values (user_type(2, 'test2', 'test2'));

select * from users_t;

-- проверка map
select * from users_t u order by value(u);

select * from users_t u order by u.reg_date;

-- проверка функции
select u.get_full_name() from users_t u;

-- проверка процедуры
declare
    user user_type;
begin
    select value(u) into user from users_t u
    where u.USER_ID = 1;
    DBMS_OUTPUT.PUT_LINE('Name: ' || user.NAME);
    user.CHANGE_NAME('newname');
    DBMS_OUTPUT.PUT_LINE('Name: ' || user.NAME);
end;


-- вставка данных из реляционных таблиц
select * from USERS;
select * from USER_CREDENTIALS;

insert into users_t select user_type(
    uc.user_id,
    username,
    email
)
from USERS u inner join USER_CREDENTIALS uc
on u.USER_ID = uc.USER_ID;
commit;

select * from users_t;

-- создание объектного представления
create or replace view users_object_view
of user_type
with object identifier (user_id)
as
select u.user_id, name, surname, username, email, reg_date
from USERS u inner join USER_CREDENTIALS uc
on u.USER_ID = uc.USER_ID;

select * from users_object_view;

-- индексы по атрибуту и методу
create index idx_users_t_username on users_t(USERNAME);
select * from users_t where username = 'olga3';

create index idx_users_t_reg_date on users_t(reg_date);
select * from users_t u where u.reg_date = sysdate - 1;

create bitmap index idx_users_t_reg_date2 on users_t();

begin
    for i in 1..10000 loop
        insert into users_t values(
            user_type(
                i + 100,
                'user' || i,
                'user' || i || '@mail.com'
            )
        );
    end loop;
end;
commit;
select * from users_t;





-- туры
select * from TRAVEL_PACKAGES;

create or replace type travel_package_type as object(
    travel_package_id number,
    name varchar2(50),
    start_date date,
    end_date date,
    price number(10, 2),
    article varchar2(100),
    constructor function travel_package_type(
        p_travel_package_id number,
        p_price varchar2,
        p_article varchar2
    ) return self as result,

    member function get_article return varchar2,
    member procedure change_name(new_name varchar2),
    map member function get_start_date return date
    --order member function compare(travel_pkg travel_package_type) return integer
);

create or replace type body travel_package_type as
    constructor function travel_package_type(
        p_travel_package_id number,
        p_price varchar2,
        p_article varchar2
    ) return self as result is
    begin
        self.travel_package_id := p_travel_package_id;
        self.name := 'default';
        self.price := p_price;
        self.article := p_article;
        self.start_date := current_date;
        self.end_date := self.start_date + interval '7' day;
        return;
    end;

    member function get_article return varchar2 is
    begin
        return article;
    end;

    member procedure change_name(new_name varchar2) is
    begin
        self.name := new_name;
    end;

    map member function get_start_date return date is
    begin
        return start_date;
    end;

--     order member function compare(travel_pkg travel_package_type) return integer is
--     begin
--         if start_date < travel_pkg.start_date then
--             return 1;
--         elsif start_date > travel_pkg.start_date then
--             return -1;
--         else
--             return 0;
--         end if;
--     end;
end;


-- создаем табличку
drop table travel_pkg_t;
create table travel_pkg_t of travel_package_type;


-- проверка конструктора
insert into travel_pkg_t values (travel_package_type(1, 1000.2, 'test1'));
insert into travel_pkg_t values (travel_package_type(2, 1000.3, 'test2'));

select * from travel_pkg_t;

-- проверка map
select * from travel_pkg_t t order by value(t);

-- проверка функции
select t.get_article() from travel_pkg_t t;

-- проверка процедуры
declare
    travel_pkg travel_package_type;
begin
    select value(t) into travel_pkg from travel_pkg_t t
    where t.TRAVEL_PACKAGE_ID = 1;
    DBMS_OUTPUT.PUT_LINE('Name: ' || travel_pkg.NAME);
    travel_pkg.CHANGE_NAME('newname');
    DBMS_OUTPUT.PUT_LINE('Name: ' || travel_pkg.NAME);
end;


-- вставка данных из реляционных таблиц
select * from TRAVEL_PACKAGES;

insert into travel_pkg_t select travel_package_type(
    travel_package_id,
    price,
    article
)
from TRAVEL_PACKAGES;
commit;

select * from travel_pkg_t;

-- создание объектного представления
create or replace view travel_package_object_view
of travel_package_type
with object identifier (travel_package_id)
as
select travel_package_id, name, start_date, end_date, price, article
from TRAVEL_PACKAGES;

select * from travel_package_object_view;

-- индексы по атрибуту и методу
create index idx_travel_pkg_t_article on travel_pkg_t(ARTICLE);
select * from travel_pkg_t where article = 'test1';

create index idx_travel_pkg_t_start_date on travel_pkg_t(START_DATE);
create index idx_travel_pkg_t_start_date on travel_pkg_t(START_DATE);
select * from travel_pkg_t t where t.start_date > sysdate - 1;

begin
    for i in 1..10000 loop
        insert into travel_pkg_t values(
            travel_package_type(
                i + 100,
                1000.3,
                'travel_pkg' || i
            )
        );
    end loop;
end;

select * from travel_pkg_t;










