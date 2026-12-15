create extension if not exists pgcrypto;
create table if not exists public.game_rooms (
 id uuid primary key default gen_random_uuid(), room_code text unique not null,
 host_player_id uuid, status text not null default 'lobby' check(status in ('lobby','playing','finished')),
 settings jsonb not null default '{"triviaSeconds":30,"challengeSeconds":45}'::jsonb,
 current_round_id uuid, current_card jsonb, current_turn_index integer not null default 0,
 round_number integer not null default 0, created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create table if not exists public.game_players (
 id uuid primary key default gen_random_uuid(), room_id uuid not null references public.game_rooms(id) on delete cascade,
 display_name text not null check(char_length(display_name) between 1 and 24),
 score integer not null default 0, player_order integer not null, avatar_id text not null default 'al-brownlee', is_host boolean not null default false,
 connected boolean not null default true, created_at timestamptz not null default now(),
 unique(room_id,player_order)
);
create table if not exists public.game_answers (
 id uuid primary key default gen_random_uuid(), room_id uuid not null references public.game_rooms(id) on delete cascade,
 round_number integer not null, player_id uuid not null references public.game_players(id) on delete cascade,
 answer_text text not null default '', submitted_at timestamptz not null default now(),
 points_awarded integer not null default 0, unique(room_id,round_number,player_id)
);
create table if not exists public.game_used_cards (
 id uuid primary key default gen_random_uuid(), room_id uuid not null references public.game_rooms(id) on delete cascade,
 card_id text not null, used_at timestamptz not null default now(), unique(room_id,card_id)
);
alter table public.game_players add column if not exists avatar_id text not null default 'al-brownlee';
alter table public.game_rooms enable row level security;
alter table public.game_players enable row level security;
alter table public.game_answers enable row level security;
alter table public.game_used_cards enable row level security;
drop policy if exists "party game rooms access" on public.game_rooms;
create policy "party game rooms access" on public.game_rooms for all to anon, authenticated using(true) with check(true);
drop policy if exists "party game players access" on public.game_players;
create policy "party game players access" on public.game_players for all to anon, authenticated using(true) with check(true);
drop policy if exists "party game answers access" on public.game_answers;
create policy "party game answers access" on public.game_answers for all to anon, authenticated using(true) with check(true);
drop policy if exists "party game used cards access" on public.game_used_cards;
create policy "party game used cards access" on public.game_used_cards for all to anon, authenticated using(true) with check(true);
do $$ begin alter publication supabase_realtime add table public.game_rooms; exception when duplicate_object then null; end $$;
do $$ begin alter publication supabase_realtime add table public.game_players; exception when duplicate_object then null; end $$;
do $$ begin alter publication supabase_realtime add table public.game_answers; exception when duplicate_object then null; end $$;
