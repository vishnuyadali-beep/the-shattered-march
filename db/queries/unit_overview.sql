select u.side, u.class, t.terrain, t.height, c.move, c.attack, c.defense
from units u
join tiles t
on (u.row_num, u.col_num) = (t.row_num, t.col_num)  
join classes c 
on u.class = c.name;