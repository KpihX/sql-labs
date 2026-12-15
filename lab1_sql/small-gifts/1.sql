create or replace view gift_desc as
  select id, descr 
  from gift
  where price > 7000;

select * from gift_desc;
