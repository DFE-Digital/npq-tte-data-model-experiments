insert into courses (name,                  enforce_declaration_order, required_declarations)
values ('Leading teacher development',      true,                      '{"started", "completed"}'),
       ('Early years leadership',           true,                      '{"started", "retained-1", "retained-2", "completed"}'),
       ('Excellence in reception teaching', false,                     '{"started", "completed"}');

insert into lead_providers (name)
values ('Lead provider A'),
       ('Lead provider B'),
       ('Lead provider C');

insert into institutions (name)
values ('Grange Hill'),
       ('Bayside High School'),
       ('Springfield Elementary');

insert into teachers (name)
values ('Tim Henman'),
       ('Serena Williams'),
       ('Martina Hingis'),
       ('Pete Sampras');

insert into accounts (teacher_name, email)
values
  ('Tim Henman', 'tim@hotmail.com'),
  ('Tim Henman', 'tim@gmail.com'),
  ('Serena Williams', 'sw@gmail.com'),
  ('Martina Hingis', 'martina@yahoo.com'),
  ('Pete Sampras', 'pete.sampras@gmail.com');

insert into contracts
  (name,                     lead_provider_name)
values
  ('Lead provider A - 2026', 'Lead provider A');

insert into contract_courses
  (id, contract_name,            course_name)
values
  (1,  'Lead provider A - 2026', 'Leading teacher development'),
  (2,  'Lead provider A - 2026', 'Early years leadership');

insert into registration_periods
  (id, start_date,  finish_date)
values
  (1, '2026-03-01', '2026-06-01'),
  (2, '2026-09-01', '2026-12-01');

insert into applications
  (id,  registration_period_id,  teacher_name,      institution_name)
values
  (1,   1,                       'Tim Henman',      'Grange Hill'),
  (2,   1,                       'Serena Williams', 'Bayside High School'),
  (3,   2,                       'Pete Sampras',    'Springfield Elementary');
