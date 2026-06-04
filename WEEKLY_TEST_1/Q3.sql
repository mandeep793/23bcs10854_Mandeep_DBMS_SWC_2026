select s1.sub_id as post_id,count(distinct(s1.sub_id)) as number_of_comments
from submissions as s1
join submissions as s2
on s2.parent_id=s1.sub_id
where s1.parent_id=NULL
group by s2.parent_id;
