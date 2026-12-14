# Fuel, Pace & Poor Decisions
Vite + React + Supabase multiplayer party-game starter.

## Included
- 1,000 cards in `src/cards.json`
- 2–8 player rooms with room codes
- Live room/player/answer updates
- Simultaneous trivia submissions
- Individual challenge turns
- Host reveal and manual scoring
- Supabase database schema in `supabase-schema.sql`

## Setup
1. In Supabase SQL Editor, run the full `supabase-schema.sql` script.
2. Copy your Supabase Project URL and Publishable key.
3. Upload all files in this folder to a GitHub repository.
4. Import that repository into Vercel.
5. In Vercel Project Settings > Environment Variables add:
   - `VITE_SUPABASE_URL` = Project URL
   - `VITE_SUPABASE_PUBLISHABLE_KEY` = Publishable key
6. Deploy or redeploy.

## Local development
Run `npm install`, copy `.env.example` to `.env`, fill in the two values, then run `npm run dev`.

## MVP security note
The included SQL policies are deliberately permissive to make a private, no-login party-game prototype straightforward to test. Anyone with access to the public site can interact with database rows. Do not store sensitive information. Before a wider public launch, replace these policies with server-validated RPC/Edge Functions and add proper host/player authorization.

Trivia is submitted independently by all players; the host reveals answers and awards points after review. Free-text answers are not automatically graded.


## Latest update
- Expanded to 1,000 cards across trivia, bluffing, social voting, challenges, beer and cider, secret missions, race-day scenarios and wildcards.
- Added a live illustrated triathlon course with swimmers, cyclists and runners.
- Restored room-status screen transitions and added polling as a fallback to realtime updates.
- Shared answer reveals are stored in the room settings so every player sees the same reveal.

Each match draws a 30-card race from the 1,000-card library, arranged into Warm-up, The Race Begins, Mid-game Chaos, The Pub Stop and Final Sprint. Cards are not repeated within a match.
