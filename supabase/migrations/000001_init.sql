create table users (
  id uuid primary key default gen_random_uuid(),
  phone text unique not null,
  name text,
  language text default 'en',
  role text not null check (role in ('farmer', 'field_agent', 'admin')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table farms (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references users(id) on delete cascade,
  crop text not null,
  soil_type text not null,
  farm_size numeric not null,
  location_lat numeric,
  location_lng numeric,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table advisories (
  id uuid primary key default gen_random_uuid(),
  farm_id uuid not null references farms(id) on delete cascade,
  week_start date not null,
  practices text not null,
  fertilizer_schedule jsonb,
  water_schedule jsonb,
  risk_alerts jsonb,
  created_at timestamptz not null default now()
);

create table images (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references users(id) on delete cascade,
  farm_id uuid references farms(id) on delete set null,
  image_url text not null,
  disease_name text,
  severity numeric,
  treatments jsonb,
  created_at timestamptz not null default now()
);

create table listings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references users(id) on delete cascade,
  crop text not null,
  quantity numeric not null,
  expected_price numeric not null,
  fair_price_min numeric,
  fair_price_max numeric,
  status text not null check (status in ('active', 'sold', 'expired')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table transactions (
  id uuid primary key default gen_random_uuid(),
  listing_id uuid not null references listings(id) on delete cascade,
  buyer_name text,
  buyer_phone text,
  price numeric not null,
  quantity numeric not null,
  created_at timestamptz not null default now()
);

create table notifications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references users(id) on delete cascade,
  type text not null check (type in ('weather', 'price', 'scheme')),
  title text not null,
  body text not null,
  read boolean not null default false,
  created_at timestamptz not null default now()
);

create index idx_farms_user_id on farms(user_id);
create index idx_images_user_id on images(user_id);
create index idx_listings_crop on listings(crop);
create index idx_notifications_user_id on notifications(user_id);
