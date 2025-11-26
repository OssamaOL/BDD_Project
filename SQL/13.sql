-- 13
select baggage_type, count(*) as total_bags
from baggage
group by baggage_type;
