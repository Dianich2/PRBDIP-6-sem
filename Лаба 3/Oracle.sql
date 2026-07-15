select * from locations;
--- Задание 2 ---
create or replace procedure get_all_subnodes(
    cur_parent_id number
) is
begin
    for buf in (
        select location_name,
               LEVEL,
               SYS_CONNECT_BY_PATH(location_name, '/') as path
        from Locations
        start with location_id = cur_parent_id
        connect by prior location_id = parent_id
    ) loop
        DBMS_OUTPUT.PUT_LINE('Location name: ' || buf.location_name || ', Level: ' || buf.level || ', Path: ' || buf.path);
    end loop;
end;

insert into Locations (location_name, description, location_type, parent_id)
values ('Район Лара', 'Песчаные пляжи', 'District', 9);

insert into Locations (location_name, description, location_type, parent_id)
values ('Район Коньяалты', 'Галечные пляжи', 'District', 9);

insert into Locations (location_name, description, location_type, parent_id)
values ('Район Саккала', 'Старый город', 'District', 11);
commit;

begin
    get_all_subnodes(8);
end;

--- Задание 3 ---
create or replace procedure add_child_node(
	cur_parent_id number,
	v_location_name varchar2,
	v_description varchar2,
	v_location_type varchar2
) is
begin
    if cur_parent_id is null then
        return;
    end if;

    insert into locations(location_name, description, location_type, parent_id)
    values (v_location_name, v_description, v_location_type, cur_parent_id);
    commit;
end;

select * from locations;

begin
    add_child_node(8, 'Test', null, 'test');
end;

begin
    add_child_node(21, 'Test2', null, 'test2');
end;

begin
    add_child_node(42, 'Test3', null, 'test3');
end;

delete from locations where location_name like 'Test%';

--- Задание 4 ---
create or replace procedure move_child_node(
    old_parent_node_id number,
    new_parent_node_id number
) is
begin
    if old_parent_node_id = new_parent_node_id then
        return;
    end if;

    declare
        v_count number;
    begin
        select count(*) into v_count
        from locations
        where location_id = new_parent_node_id
        start with parent_id = old_parent_node_id
        connect by prior location_id = parent_id;
        if v_count > 0 then
            raise_application_error(-20003, 'Перемещение невозможно так как образуется цикл.');
        end if;
    end;

    update locations set parent_id = new_parent_node_id where parent_id = old_parent_node_id;
    commit;

    exception
    when others then
        rollback;
        raise;
end;

select * from locations;

begin
    move_child_node(21, 22);
end;

begin
    move_child_node(22, 21);
end;