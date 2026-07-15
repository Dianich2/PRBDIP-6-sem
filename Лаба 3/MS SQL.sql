--- Задание 2 ---
create procedure get_all_subnodes(@cur_parent_node hierarchyid) as
begin
	if @cur_parent_node is null
		return;
	select location_name, location_node.GetLevel() - @cur_parent_node.GetLevel() as Уровень, 
	location_node.ToString() as Абсолютный_путь  from Locations 
	where location_node.IsDescendantOf(@cur_parent_node) = 1 order by location_node;
end;
go
drop procedure get_all_subnodes;
go

declare @cur hierarchyid = '/';
exec get_all_subnodes @cur;

--- Вставляем новые узлы ---
declare @antalya hierarchyid;
select @antalya = location_node from Locations where location_name = 'Анталья';

insert into Locations (location_name, description, location_type, location_node)
values ('Район Лара', 'Песчаные пляжи', 'District', @antalya.GetDescendant(NULL, NULL));

declare @lara hierarchyid;
select @lara = location_node from Locations where location_name = 'Район Лара';

insert into Locations (location_name, description, location_type, location_node)
values ('Район Коньяалты', 'Галечные пляжи', 'District', @antalya.GetDescendant(@lara, NULL));

declare @hurghada hierarchyid;
select @hurghada = location_node from Locations where location_name = 'Хургада';
insert into Locations (location_name, description, location_type, location_node)
values ('Район Саккала', 'Старый город', 'District', @hurghada.GetDescendant(NULL, NULL));

select * from Locations;

declare @root_path hierarchyid = '/'
exec get_all_subnodes @root_path;
go

--- Задание 3 ---
drop procedure add_child_node;

create procedure add_child_node(
	@cur_parent_node hierarchyid,
	@location_name varchar(100),
	@description varchar(1000),
	@location_type varchar(50)
) as
begin
	if @cur_parent_node is null
		return;
	declare @last_child hierarchyid;
	select @last_child = max(location_node) from Locations 
	where location_node.GetAncestor(1) = @cur_parent_node;

	if @last_child is null
		insert into Locations (location_name, description, location_type, location_node)
        values (@location_name, @description, @location_type, @cur_parent_node.GetDescendant(null, null));
	else
		insert into Locations (location_name, description, location_type, location_node)
        values (@location_name, @description, @location_type, @cur_parent_node.GetDescendant(@last_child, null));
end;


declare @buf hierarchyid = '/1/';
exec add_child_node @buf, 'Test', null, 'test';

declare @buf hierarchyid = '/1/1/1/';
exec add_child_node @buf, 'Test2', null, 'test2';

declare @buf hierarchyid = '/1/1/1/1/';
exec add_child_node @buf, 'Test3', null, 'test3';

declare @buf hierarchyid = '/2/';
exec add_child_node @buf, 'Test4', null, 'test4';

select location_id, location_name, description, location_node.ToString() from Locations;

delete from Locations where location_name like 'Test%';

--- Задание 4 ---
drop procedure move_child_node;
create or alter procedure move_child_node(@old_parent_node hierarchyid, @new_parent_node hierarchyid)
as begin
    if @old_parent_node is null or @new_parent_node is null
        return;
    begin try
        if not exists (select 1 from locations where location_node = @old_parent_node)
            return;
        if not exists (select 1 from locations where location_node = @new_parent_node)
            return;
        if @new_parent_node.IsDescendantOf(@old_parent_node) = 1
            return;

        declare @child hierarchyid;
        declare @last_child hierarchyid;
        declare @new_child_location hierarchyid;
        declare child_cursor cursor local for
        select location_node from Locations
        where location_node.GetAncestor(1) = @old_parent_node;

        open child_cursor;
        fetch next from child_cursor into @child;
        while @@fetch_status = 0
        begin
            select top 1 @last_child = location_node from locations
            where location_node.GetAncestor(1) = @new_parent_node
            order by location_node desc;

            set @new_child_location = @new_parent_node.GetDescendant(@last_child, null);
            update locations set location_node =
            location_node.GetReparentedValue(@child, @new_child_location)
            where location_node.IsDescendantOf(@child) = 1;
            fetch next from child_cursor into @child;
        end
        close child_cursor;
    end try
    begin catch
        print error_message();
    end catch
end;
go


select location_id, location_name, description, location_node.ToString() from Locations;
go

declare @old_parent_node hierarchyid = '/1/1/1/', @new_parent_node hierarchyid = '/1/1/2/';
exec move_child_node @old_parent_node, @new_parent_node;

declare @old_parent_node hierarchyid = '/2/', @new_parent_node hierarchyid = '/1/';
exec move_child_node @old_parent_node, @new_parent_node;


select location_id, location_name, description, location_node.ToString() from Locations;

delete from Locations;

insert into Locations (location_name, description, location_type, location_node) values 
('Турция', 'Солнечная страна', 'Country', hierarchyid::Parse('/1/')),
('Анталья', 'Курортный город', 'City', hierarchyid::Parse('/1/1/')),
('Египет', 'Страна пирамид', 'Country', hierarchyid::Parse('/2/')),
('Хургада', 'Красное море', 'City', hierarchyid::Parse('/2/1/'));

declare @antalya hierarchyid;
select @antalya = location_node from Locations where location_name = 'Анталья';

insert into Locations (location_name, description, location_type, location_node)
values ('Район Лара', 'Песчаные пляжи', 'District', @antalya.GetDescendant(NULL, NULL));

declare @lara hierarchyid;
select @lara = location_node from Locations where location_name = 'Район Лара';

insert into Locations (location_name, description, location_type, location_node)
values ('Район Коньяалты', 'Галечные пляжи', 'District', @antalya.GetDescendant(@lara, NULL));

declare @hurghada hierarchyid;
select @hurghada = location_node from Locations where location_name = 'Хургада';
insert into Locations (location_name, description, location_type, location_node)
values ('Район Саккала', 'Старый город', 'District', @hurghada.GetDescendant(NULL, NULL));

