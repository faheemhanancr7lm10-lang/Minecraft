# CRAFTVERSE
Minecraft-inspired voxel crafting and survival game. Raw WebGL2, a single static `index.html`, no build step and no backend.

## Run locally
Open `index.html` in a browser, or run `npx serve .`

## Deploy to Vercel
1. Import this repo at vercel.com/new.
2. Framework preset: Other. No build command, output directory `.`
3. Deploy.

## Supabase (optional)
Worlds are saved in the browser's localStorage, so Supabase is not needed to run the game.
`supabase/schema.sql` is a ready table with row-level security for future cloud saves.
