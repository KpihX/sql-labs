select c.cname, sum(4 - p.porder) as support
from category c
left join preference p on c.cid = p.cid
where c.cname like 'M%'
-- where c.cid in (p.cid, null) and c.cname like 'M%'
group by c.cid
order by support desc;
