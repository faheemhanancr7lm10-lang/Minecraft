# CRAFTVERSE
Minecraft-inspired voxel crafting and survival game. Raw WebGL2, a single static `index.html`, no build step and no backend.

## Run locally
Open `index.html` in a browser, or run `npx serve .`

## Deploy to Vercel
1. Push this folder to a GitHub repo.
2. vercel.com/new, import the repo. Framework preset: Other. No build command, output directory `.`
3. Deploy.

## Supabase (optional)
The game saves worlds to the browser's localStorage and needs no Supabase to run.
`supabase/schema.sql` is a ready table with row-level security for cloud saves, which is not wired into the game yet.

`game.source.html` is the commented, unminified source; `index.html` is the minified build served by Vercel.
