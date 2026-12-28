# Surprise Me

<img src="icon.png" width="128" alt="A die with a play button in the middle">

A tiny Mac app for when you're tired of scrolling. Open it and a random English movie or series starts playing in Chrome, on Netflix, BBC Player (through Prime Video) or JioHotstar.

**No Mac? Use the web version:** https://knowjoby.github.io/watchlist/surprise.html

## Install

You need Google Chrome, signed in to the services, and Python 3 (it comes with Apple's command line tools: `xcode-select --install`).

```
git clone https://github.com/knowjoby/surprise-me.git
cd surprise-me && ./install.sh
```

Then press Cmd+Space and type **Surprise Me**. Don't like the pick? Open it again.

## How it picks

- One of the services at random, then a title. Titles marked `weight: 3` come up more often.
- Your last 40 picks aren't repeated. They are kept in `history.json` on your Mac only.
- If `~/watchlist/watchlist.json` exists ([my watchlist](https://github.com/knowjoby/watchlist) format), it skips what you've watched, dropped, paused or rated 5 or less, and resumes what you're watching.

`surprise.py movie` or `surprise.py series` limits the pick; `--dry-run` shows it without playing.

## Changing the titles

Edit the lists in `build_titles.py` and run it to rewrite `titles.json`. Links were checked in India in December 2026; other countries have different catalogues.

Not affiliated with Netflix, the BBC, Amazon or JioHotstar.
