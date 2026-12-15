select g.id, g.descr, g.price
from gift g
where g.price < (
  select sum(c.amount)
  from contribution c
);
