-- 1 --
create tablespace LOB_Store
datafile 'C:\PRBDIP\LOB_STORE.dbf'
size 100m
autoextend on next 500K
extent management local;

-- 2 --
drop directory dirForDocuments;
create directory dirForDocuments as 'C:\PRBDIP\Docs';

-- 3 --
create user lob_user identified by "123"
default tablespace LOB_Store
quota unlimited on LOB_Store
account unlock;

grant create session,
      create table
      to lob_user;

grant read,
      write
      on directory dirForDocuments
      to lob_user;


-- 5 --
drop table test;
create table test(
      ID number,
      FOTO BLOB,
      DOC BFILE
);

-- 6 --
insert into test(ID, FOTO, DOC)
values (1,
        empty_blob(),
        BFILENAME('DIRFORDOCUMENTS', 'Scheduling.pdf'));

select * from test;

-- показать что все хорошо --
select
    DBMS_LOB.GETLENGTH(DOC) as file_size
from test;


declare
    v_foto BLOB;
    v_bfile BFILE;
begin
    insert into test(ID, FOTO, DOC)
    values(2,
           empty_blob(),
           NULL
    )returning FOTO into v_foto;

    v_bfile := BFILENAME('DIRFORDOCUMENTS', 'ava.jpg');
    DBMS_LOB.OPEN(v_bfile, DBMS_LOB.LOB_READONLY);

    DBMS_LOB.LOADFROMFILE(
        v_foto,
        v_bfile,
        DBMS_LOB.GETLENGTH(v_bfile)
    );

    DBMS_LOB.CLOSE(v_bfile);
    commit;
end;

select * from test;

delete from test where ID = 1 and DOC is NULL;




