# Rosin Road

A viola and music theory game for beginners, guided by Rosie (a cake of rosin).

**Play:** https://the-grumpymonk.github.io/rosin-road/

- 17 levels across 6 areas: open strings, the staff, finger patterns, rhythm and more.
- Tuner and "note hunt": play a note on the viola and the game hears it (needs a microphone).
- Mastery Checks after stops 5, 10 and 15: 3 stars on all five stops unlocks a 10-question check; 9 right on the first try lets the player ask for a song to learn.
- Several players on one device, each with their own progress. The parent corner (press and hold) resets or removes a player.
- Progress stays in the browser (localStorage). No accounts, nothing sent anywhere.

## Build

`index.html` is a page fragment. `./build.sh` wraps it into a full page at `dist/rosin-road.html`.
`node selfcheck.js index.html` checks the music data (staff positions, frequencies, fingerings, scales, pitch detection).
`./deploy.sh` runs both and publishes the page to the `gh-pages` branch (GitHub Pages).
