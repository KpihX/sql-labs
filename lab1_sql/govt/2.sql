select distinct firstname, lastname
from person, office, heldOffice
where person.pid = heldOffice.pid and 
  office.oid = heldOffice.oid and
  office.positiontitle = 'PM';
