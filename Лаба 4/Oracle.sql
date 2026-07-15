-- НА ВСЯКИЙ СЛУЧАЙ --
drop table COUNTRIES purge;
delete from user_sdo_geom_metadata
where table_name = 'COUNTRIES';
commit;

select * from v$option where parameter = 'Spatial';

-- 6 --
select column_name, data_type from USER_TAB_COLUMNS where TABLE_NAME = 'COUNTRIES';
select distinct c.geom.SDO_GTYPE from COUNTRIES c;

-- 7 --
select srid from user_sdo_geom_metadata where table_name = 'COUNTRIES';
select distinct c.GEOM.sdo_srid from COUNTRIES c;

-- 8 --
select column_name, data_type from USER_TAB_COLUMNS where TABLE_NAME = 'COUNTRIES' and DATA_TYPE <> 'SDO_GEOMETRY';

-- 9 --
select continent, SDO_UTIL.TO_WKTGEOMETRY(geom) from COUNTRIES;

-- 10.1 --
-- просто проверка есть ли пересечения --
select c1.CONTINENT, c2.CONTINENT from COUNTRIES c1
cross join COUNTRIES c2 where c1.CONTINENT < c2.CONTINENT
and SDO_ANYINTERACT(c1.GEOM, c2.GEOM) = 'TRUE' group by c1.CONTINENT, c2.CONTINENT;

-- тоже но типо более крутая проверка --
select c1.CONTINENT, c2.CONTINENT from COUNTRIES c1
cross join COUNTRIES c2 where c1.CONTINENT < c2.CONTINENT
and SDO_RELATE(c1.GEOM, c2.GEOM, 'mask=ANYINTERACT') = 'TRUE'
group by c1.CONTINENT, c2.CONTINENT;

-- и теперь уже с нахождением самих точек пересечения --
select c1.CONTINENT, c2.CONTINENT,
SDO_GEOM.SDO_INTERSECTION(c1.GEOM, c2.GEOM, 0.005) from COUNTRIES c1
cross join COUNTRIES c2 where c1.CONTINENT < c2.CONTINENT
and SDO_GEOM.SDO_INTERSECTION(c1.GEOM, c2.GEOM, 0.005) is not null;

-- 10.2 --
-- тут типо по сути наша каждая геометрия разбивается на вершины и вот получаем
-- их координаты
select c.CONTINENT, x, y from COUNTRIES c, TABLE(SDO_UTIL.GETVERTICES(c.GEOM))
where c.CONTINENT = 'Europe';

-- 10.3 --
select CONTINENT, sum(SDO_GEOM.SDO_AREA(GEOM, 0.005, 'unit=SQ_KM'))
from COUNTRIES group by CONTINENT;

-- 11 --
-- точка ручками --
insert into COUNTRIES (CONTINENT, GEOM)
values('Dot1',
SDO_GEOMETRY(2001, 4326, SDO_POINT_TYPE(22, 22, NULL), NULL, NULL));

-- линия ручками --
insert into COUNTRIES (CONTINENT, GEOM)
values('Line1',
SDO_GEOMETRY(2002, 4326, NULL, SDO_ELEM_INFO_ARRAY(1, 2, 1),
SDO_ORDINATE_ARRAY(22, 22, 122, 122)));

-- полигон ручками --
insert into COUNTRIES (CONTINENT, GEOM)
values('Polygon1',
SDO_GEOMETRY(2003, 4326, NULL, SDO_ELEM_INFO_ARRAY(1, 1003, 1),
SDO_ORDINATE_ARRAY(30, 30, 50, 30, 50, 50, 30, 50, 30, 30)));

select CONTINENT, GEOM from COUNTRIES where CONTINENT like '%1';


-- 12 --
select c1.CONTINENT, c1.GEOM, c2.CONTINENT from COUNTRIES c1 cross join COUNTRIES c2
where c1.CONTINENT <> c2.CONTINENT and c2.CONTINENT like '%1'
and SDO_RELATE(c2.GEOM, c1.GEOM, 'mask=INSIDE') = 'TRUE';

-- 13 --
select * from USER_INDEXES where TABLE_NAME = 'COUNTRIES';

create index sidx_COUNTRIES_GEOM on COUNTRIES(GEOM)
indextype is MDSYS.SPATIAL_INDEX;

-- 14 --
create or replace function ret_obj(
    x number,
    y number
) return SDO_GEOMETRY is
    dot SDO_GEOMETRY := SDO_GEOMETRY(2001, 4326, SDO_POINT_TYPE(x, y, NULL), NULL, NULL);
    obj SDO_GEOMETRY;
begin
    if x > 180 or x < -180 or y > 90 or y < -90 then
        return null;
    end if;

    select c1.GEOM into obj from COUNTRIES c1
    where SDO_RELATE(dot, c1.GEOM, 'mask=INSIDE') = 'TRUE';
    return obj;
end;

select ret_obj(22, 22) as test from dual;


select SDO_UTIL.TO_WKBGEOMETRY(GEOM) from COUNTRIES;
select SDO_UTIL.TO_WKTGEOMETRY(GEOM) from COUNTRIES;
select GEOM from COUNTRIES;

select c1.CONTINENT, c2.CONTINENT from COUNTRIES c1
cross join COUNTRIES c2 where c1.CONTINENT < c2.CONTINENT
and SDO_RELATE(c1.GEOM, c2.GEOM, 'mask=ANYINTERACT') = 'TRUE'
group by c1.CONTINENT, c2.CONTINENT;
