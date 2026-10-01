create table lead_providers (
  name text primary key
);

create table contracts (
  name text primary key,
  lead_provider_name text references lead_providers(name)
  /*
   * we should probably hold the contract's boundary dates and
   * ensure related registration_periods exist within them:
   *
   * - monthly service fee
   * - number of payment periods
   * - per participant price
   * - service fee installments
   * - service fee percentage
   * - targeted delivery funding per participant
   *
   * also, recruitment target could be held at:
   *
   * - the contract level (how many teachers do we aim to recruit
   *   for the entirity of this contract?)
   * - the registration period (how many teachers do we aim to
   *   recruit in just this reg period)
   * - perhaps both?
   */
);

create type declaration_type AS enum ('started', 'retained-1', 'retained-2', 'completed');

create table courses (
  name text primary key,
  required_declarations declaration_type[],

  /*
   * enforce_declaration_order came up in the discussion as a course-level
   * setting for only allowing sequential declarations
   *
   * if we use an extra API parameter it might not be required though
   */
  enforce_declaration_order boolean default true
);

create table contract_courses (
  id serial primary key,
  contract_name text references contracts(name),
  course_name text references courses(name)
  /*
  * we could also hold a recruitment target per registration
  * period; this would allow us to set targets per course
  * on a given contract
  *
  * if a course has multiple registration periods on a single
  * contract we'd probably want to combine them or model the
  * targets slightly differently
  */
);

create table teachers (
  name text primary key
);

create table accounts (
  email text primary key,
  teacher_name text references teachers(name),
  scheme text default 'get-an-identity'
);

create table institutions (
  name text primary key
);

create table registration_periods (
  id integer primary key,
  contract_course_id integer references contract_courses(id),
  start_date date not null,
  finish_date date
);

create table applications (
  id integer primary key,
  registration_period_id integer references registration_periods(id),
  teacher_name text references teachers(name),
  institution_name text references institutions(name)
)
