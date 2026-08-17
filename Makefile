database_name=pitt_data_model_experiment

reload: down up

up:
	createdb ${database_name}
	psql ${database_name} < schema.sql
	psql ${database_name} < data.sql

down:
	dropdb ${database_name}
