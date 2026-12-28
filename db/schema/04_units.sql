create table units(
	unit_id integer generated always as identity primary key,
	side VARCHAR(50) not null check(side = 'player' or side = 'enemy'),
	class varchar(50) not null references classes(name),
	row_num integer not null, 
	col_num integer not null,
	current_hp integer not null check(current_hp >= 0),
	foreign key (row_num, col_num) references tiles(row_num, col_num),
	unique(row_num, col_num)
);