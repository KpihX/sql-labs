select distinct p1.pid, p2.pid
from person p1, person p2, heldOffice h1, heldOffice h2
where p1.pid <> p2.pid and p1.pid = h1.pid and p2.pid = h2.pid and
h1.ystart <= h2.yend and h2.ystart <= h1.yend and
((h1.oid = 1 and h2.oid <> 1) or (h1.oid = 2 and (h2.oid not in (1, 2))))
ORDER BY p1.pid ASC;
