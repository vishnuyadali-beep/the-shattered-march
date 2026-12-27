create table terrain(
	name VARCHAR(50) primary key,
	move_cost INT check (move_cost >= 1),
	is_passable BOOL not null,
	CHECK((is_passable is True and move_cost is not Null) or (is_passable is false and move_cost is Null))
);