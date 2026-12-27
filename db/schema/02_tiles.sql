create table tiles(
	row_num integer check(row_num >= 1),
	col_num integer check(col_num >= 1),
	terrain VARCHAR(50) not null references terrain(name),
	height integer not null check(height between 0 and 3),
	primary key (row_num, col_num)

);