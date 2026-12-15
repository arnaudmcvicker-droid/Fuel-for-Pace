-- Run this once in Supabase → SQL Editor → New query → Run.
-- Adds persistent player avatars to your existing game_players table.
alter table public.game_players
add column if not exists avatar_id text not null default 'al-brownlee';
