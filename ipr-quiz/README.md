# IPR Interactive Quiz — HU1006-1

A single-file interactive quiz app for **HU1006-1: Introduction to Intellectual Property Rights** (330 MCQs across Units 1, 2 & 3).

Open `index.html` in any browser — no build step, no dependencies beyond the Tailwind CDN.

## Features

- **Study mode** — browse all 330 questions with filters (unit, saved ★, missed ✕), keyword/`#number` search, custom question range, practice (instant feedback) and exam modes, option/question shuffling.
- **Practice sessions** — build custom drills: pick which units to include, then either all questions, a random N questions, or a question range. Practice or exam mode per session. Sessions, progress and scores are saved to `localStorage` and survive page reloads. Resume, retry missed questions, or delete sessions any time.
- **Modern UI** — glassmorphism cards over an animated aurora background, spring-loaded card transitions, staggered option animations, shake-on-wrong, confetti bursts and screen pulses on streaks and completions.
- **Sound effects** — synthesized with the Web Audio API (no audio files): clicks, correct/wrong chimes, streak fanfares, session-completion victory theme. Toggle in the header; the preference is saved.
- **Scorecard** — attempted/correct/missed/accuracy with animated count-ups and per-unit breakdown, full answer review, retry-missed.
- **Share & challenge** — copy links, native share, score-challenge links (`?challenge=Name&score=45/50`), standalone HTML download.
- **Keyboard** — ←/→ navigate, 1–4 select options. Mobile: swipe on the card.
- Dark/light theme, all progress persisted locally.

## Sessions & storage

Everything (answers, bookmarks, streaks, sessions) is stored in `localStorage` under `ipr_quiz_state_v3`. Progress from the earlier `ozwin_ipr_quiz_mobile_v2` builds is migrated automatically on first load.

## Hosting

Drop `index.html` on any static host (GitHub Pages, tiiny.host, Netlify Drop) or just open it locally.
