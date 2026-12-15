select distinct firstname, lastname
from person p, heldOffice h, office o
where p.pid = h.pid and h.oid = o.oid and
  o.positiontitle != 'MinDef';
