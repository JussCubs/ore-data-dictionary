-- Suggested normalized ORE analytics schema.
-- Types use PostgreSQL syntax; adapt for DuckDB/BigQuery as needed.

create table sources (
  source_id text primary key,
  name text not null,
  url text not null,
  category text not null,
  owner text,
  cadence text,
  limitations text
);

create table ore_rounds (
  round_id bigint primary key,
  signature text,
  start_slot bigint,
  end_slot bigint,
  ts timestamptz,
  winning_square integer,
  rng numeric,
  top_miner text,
  num_winners bigint,
  motherlode_ore numeric,
  total_deployed_sol numeric,
  total_vaulted_sol numeric,
  total_winnings_sol numeric,
  total_minted_ore numeric,
  deployed_winning_square_sol numeric,
  source_id text references sources(source_id),
  observed_at timestamptz not null default now()
);

create table ore_deploys (
  id bigserial primary key,
  signature text not null,
  round_id bigint,
  authority text,
  signer text,
  amount_sol numeric,
  mask numeric,
  strategy bigint,
  total_squares integer,
  ts timestamptz,
  source_id text references sources(source_id)
);

create table ore_claims (
  id bigserial primary key,
  signature text not null,
  authority text,
  claim_type text check (claim_type in ('SOL','ORE','unknown')),
  amount numeric,
  raw_amount numeric,
  ts timestamptz,
  source_id text references sources(source_id)
);

create table ore_buybacks (
  id bigserial primary key,
  signature text,
  ore_buried numeric,
  ore_shared numeric,
  sol_amount numeric,
  new_circulating_supply numeric,
  ts timestamptz,
  source_id text references sources(source_id)
);

create table ore_miners (
  authority text primary key,
  last_round_id bigint,
  rewards_sol numeric,
  refined_ore numeric,
  unrefined_ore numeric,
  lifetime_rewards_ore numeric,
  lifetime_deployed_sol numeric,
  lifetime_rewards_sol numeric,
  source_id text references sources(source_id),
  observed_at timestamptz not null
);

create table ore_automation_accounts (
  authority text primary key,
  executor text,
  amount_sol numeric,
  balance_sol numeric,
  fee_sol numeric,
  strategy bigint,
  mask numeric,
  reload boolean,
  max_production_cost_sol_per_ore numeric,
  min_motherlode_ore numeric,
  max_motherlode_ore numeric,
  observed_at timestamptz not null
);

create table ore_market_observations (
  id bigserial primary key,
  provider text not null,
  observed_at timestamptz not null,
  base_mint text not null,
  quote_mint text,
  price_usd numeric,
  liquidity_usd numeric,
  volume_24h_usd numeric,
  market_cap_usd numeric,
  source_url text
);
