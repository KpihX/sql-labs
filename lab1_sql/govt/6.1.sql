with durations as (
  select y1.ystart, y1.yend, (y1.yend - y1.ystart) as duration
  from heldOffice y1, heldOffice y2
  where y1.ystart = y2.ystart and y1.yend = y2.yend
    and y1.pid < y2.pid
) select y.ystart, y.yend
from durations y
where y.duration = (
  select max(duration)
  from durations
);
