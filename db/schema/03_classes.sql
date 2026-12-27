create table classes(
	name VARCHAR(50) primary key, 
	move integer not null check(move >= 1), 
	min_range integer not null check(min_range >= 1),
	max_range integer not null check(min_range <= max_range),
	health integer not null check(health >= 1),
	attack integer not null check(attack >= 1),
	defense integer not null check(defense >= 1),
	can_climb_cliffs boolean not null
);