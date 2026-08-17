insert into courses (name,      enforce_declaration_order, required_declarations)
values ('Serve and volley',     true,                      '{"started", "completed"}'),
       ('Footwork and agility', true,                      '{"started", "retained-1", "retained-2", "completed"}'),
       ('Technique',            false,                     '{"started", "completed"}');

insert into lead_providers (name)
values ('Lead provider A'),
       ('Lead provider B'),
       ('Lead provider C');

insert into schools (name)
values ('Grange Hill'),
       ('Bayside High School');

insert into teachers (name)
values ('Tim Henman'),
       ('Serena Williams'),
       ('Martina Hingis'),
       ('Pete Sampras');

insert into contracts
  (name,                     lead_provider_name)
values
  ('Lead provider A - 2026', 'Lead provider A');

insert into registration_periods
  (id, contract_name,            course_name,        start_date,   finish_date)
values
  -- 2 reg periods for the same course under the same contract
  (1, 'Lead provider A - 2026', 'Serve and volley', '2026-03-01', '2026-06-01'),
  (2, 'Lead provider A - 2026', 'Serve and volley', '2026-09-01', '2026-12-01');


insert into applications
  (id,  registration_period_id,  teacher_name)
values
  (1,   1,                       'Tim Henman'),
  (2,   1,                       'Serena Williams'),
  (3,   2,                       'Pete Sampras');
