create table turn_log(
	action_id integer primary key generated always as identity,
	turn_number integer not null,
	actor_id integer not null references units(unit_id),
	action_type varchar(50) not null check(action_type in ('move', 'attack', 'shove', 'pull')),
	target_id integer references units(unit_id),
	hit boolean,
	damage integer,
	from_row integer,
	from_col integer,
	to_row integer,
	to_col integer,
	foreign key (from_row, from_col)
	references tiles(row_num, col_num),
	foreign key (to_row, to_col)
	references tiles(row_num, col_num),
	check (turn_number >= 1),
	check (damage >= 0)
);