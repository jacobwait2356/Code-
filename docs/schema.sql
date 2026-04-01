-- 360 Coatings quoting system schema (PostgreSQL)

create table customers (
  customer_id bigserial primary key,
  name text not null,
  company text,
  phone text,
  email text,
  notes text,
  default_terms text,
  created_at timestamptz not null default now()
);

create table labor_settings (
  labor_settings_id bigserial primary key,
  labor_rate numeric(10,2) not null,
  admin_rate numeric(10,2),
  blasting_rate numeric(10,2),
  coating_rate numeric(10,2),
  overhead_rate_per_hour numeric(10,2) not null,
  oven_batch_rate numeric(10,2) not null,
  shop_minimum numeric(10,2) not null,
  target_margin numeric(6,4) not null,
  pricing_increment numeric(10,2) not null default 5,
  active boolean not null default true,
  created_at timestamptz not null default now()
);

create table consumables_settings (
  consumables_settings_id bigserial primary key,
  tape_cost_assumption numeric(10,2) not null default 0,
  plug_cost_assumption numeric(10,2) not null default 0,
  blast_media_cost_assumption numeric(10,2) not null default 0,
  stripper_cost_assumption numeric(10,2) not null default 0,
  degreaser_cost_assumption numeric(10,2) not null default 0,
  pretreatment_cost_assumption numeric(10,2) not null default 0,
  packaging_cost_assumption numeric(10,2) not null default 0,
  default_consumables_fee numeric(10,2) not null default 0,
  active boolean not null default true,
  created_at timestamptz not null default now()
);

create table powder_library (
  powder_id bigserial primary key,
  brand text not null,
  product_line text,
  color text not null,
  finish text,
  cost_per_lb numeric(10,2) not null,
  minimum_billable_usage_lb numeric(10,3) not null default 0,
  coverage_sqft_per_lb numeric(10,2),
  waste_factor numeric(6,3) not null default 1.2,
  cure_temperature_f int,
  cure_time_minutes int,
  compatible_primer text,
  compatible_clear text,
  active boolean not null default true,
  created_at timestamptz not null default now()
);

create table process_templates (
  template_id bigserial primary key,
  substrate text not null,
  condition text not null,
  stage_name text not null,
  default_minutes numeric(10,2) not null,
  default_material_assumptions jsonb not null default '{}'::jsonb,
  default_notes text,
  active boolean not null default true,
  created_at timestamptz not null default now()
);

create table quotes (
  quote_id bigserial primary key,
  quote_number text not null unique,
  customer_id bigint not null references customers(customer_id),
  status text not null default 'draft',
  created_date date not null default current_date,
  expiration_date date,
  promised_turnaround text,
  notes text,
  subtotal numeric(12,2) not null default 0,
  tax numeric(12,2) not null default 0,
  total numeric(12,2) not null default 0,
  internal_margin_estimate numeric(6,4),
  created_at timestamptz not null default now()
);

create table quote_line_items (
  line_id bigserial primary key,
  quote_id bigint not null references quotes(quote_id) on delete cascade,
  part_description text not null,
  quantity int not null,
  size_class text,
  complexity text,
  substrate text,
  condition text,
  color_system text,
  est_labor_hours numeric(10,2) not null default 0,
  est_material_cost numeric(12,2) not null default 0,
  est_batch_count numeric(10,2) not null default 0,
  line_total numeric(12,2) not null default 0
);

create table quote_line_stages (
  quote_line_stage_id bigserial primary key,
  line_id bigint not null references quote_line_items(line_id) on delete cascade,
  stage_name text not null,
  enabled boolean not null default true,
  est_minutes numeric(10,2) not null default 0,
  labor_rate_used numeric(10,2) not null,
  est_material_cost numeric(12,2) not null default 0,
  stage_notes text
);

create table actual_job_log (
  job_id bigserial primary key,
  linked_quote_id bigint references quotes(quote_id),
  actual_labor_hours_by_stage jsonb not null default '{}'::jsonb,
  actual_powder_used_lb numeric(10,3) not null default 0,
  actual_rework_hours numeric(10,2) not null default 0,
  actual_chemical_usage jsonb not null default '{}'::jsonb,
  actual_batch_count numeric(10,2) not null default 0,
  actual_delivery_date date,
  actual_revenue numeric(12,2),
  gross_profit_estimate numeric(12,2),
  issues_defects_observed text,
  created_at timestamptz not null default now()
);
