select distinct firstname, lastname
from person as p, heldOffice as h
where p.pid = h.pid and h.ystart <= 2023 and 2023 <= h.yend;
