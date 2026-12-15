create or replace view couples_duration as (
  select h1.pid as pid1, h2.pid as pid2, h1.ystart, h1.yend, (h1.yend - h1.ystart) as duration
  from heldOffice h1, heldOffice h2
  where h1.pid < h2.pid and h1.ystart = h2.ystart and h1.yend = h2.yend
);

select ystart, yend
from couples_duration
where duration = (
  select max(duration)
  from couples_duration
);
