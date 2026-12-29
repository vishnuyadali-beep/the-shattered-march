select a.row_num, a.col_num, a.height, a.terrain, b.row_num, b.col_num, b.height, b.terrain
from tiles a
join tiles b
on a.row_num = b.row_num
and a.col_num + 1 = b.col_num 
where abs(a.height - b.height) >= 2
and a.terrain <> 'gap'
and b.terrain <> 'gap'
union all
select a.row_num, a.col_num, a.height, a.terrain, b.row_num, b.col_num, b.height, b.terrain
from tiles a
join tiles b
on a.row_num + 1 = b.row_num
and a.col_num = b.col_num 
where abs(a.height - b.height) >= 2
and a.terrain <> 'gap'
and b.terrain <> 'gap'