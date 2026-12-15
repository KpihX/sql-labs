select distinct *
from person p, office o, heldOffice h
where p.pid = h.pid and h.oid = o.oid;
