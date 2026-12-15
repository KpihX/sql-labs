select c.cname, sum(4 - p.porder) as support
from category c, preference p
where p.cid = c.cid and c.cname LIKE 'M%'
group by c.cid
having sum(4 - p.porder) > 0
order by support desc

