# nuld-retroachievements

> **Support the project.** NULD and this add-on are free and made in spare time. If you enjoy them, please consider a
> donation through [GitHub Sponsors](https://github.com/sponsors/danielnuld) or [Ko-fi](https://ko-fi.com/danielnuld): it
> helps keep the project going. Thank you to everyone who donates, tests or reports a problem.

An add-on for [NULD](https://github.com/danielnuld/nuld): RetroAchievements without a PC. NULD signs in, downloads a
game's set, compiles it for the in-game evaluator of NULD's Neutrino fork, and sends what was earned the next time it
starts with the network. Softcore only. **Works on a console: Tekken 5 from an MX4SIO card, unlocks sent to the account.**

NULD builds it in when it is at `addons/retroachievements` (a git submodule there), and builds without it when it is not:

    git submodule update --init addons/retroachievements
    bash build.sh          # with it
    bash build.sh RA=      # without it
    make test              # NULD's tests, and this add-on's (make test-ra)

| | |
|---|---|
| `ra_native.c` | the login, the set before a launch, the unlocks after a game (NULD's `src/ra.h` declares it) |
| `rapi.c` | requests, answers, the queue and the files between a game and the server; all of it tested on a PC |
| `net_ca.c` | the certificate roots for retroachievements.org: always checked |
| `rac/` | the achievement compiler and its formats, from the Neutrino fork (AFL 3.0, `rac/LICENSE`) |
| `rcheevos/` | the parser of [rcheevos](https://github.com/RetroAchievements/rcheevos) 12.5 (MIT) |

The on-screen texts are translated in NULD's `po/`: after changing one, run `python3 tools/po.py update` there.
The rest is GPL-3.0, as NULD.
