# About this project

This is a game for [NoirEngine](https://github.com/Noiraverse/NoirEngine). `main.scene` says what is in the game, and `main.na` has its rules in [Noira](https://github.com/Noiraverse/Noira), a small language that you may not know. Run `noi guide` before you write code. It prints the whole language on one page and works without the internet. If you are online, also read about [the scene and its components](https://github.com/Noiraverse/NoirEngine/blob/vVERSION/docs/api.md) and [the rules](https://github.com/Noiraverse/NoirEngine/blob/vVERSION/docs/noira.md) before you change them. Without the internet, go by what `main.scene` and `main.na` already do, and let `noi check` find mistakes.

`noi.txt` names the exact versions of NoirEngine and Noira. [Noi](https://github.com/Noiraverse/Noi) gets them, so use `noi` and don't install either yourself.

| Command | What it does |
|---|---|
| `noi run --headless --frames 600` | Plays 600 frames without a window and stops. Use this one to test |
| `noi run` | Plays the game in a window until someone closes it |
| `noi check` | Looks for mistakes in `main.na` |
| `noi guide` | Prints the whole language on one page |
| `noi build` | Makes the folder `dist` with the game for this system. Give people the whole folder |
| `noi add NAME` | Adds a library to `libraries`. Then write `use NAME` in `main.na`. It has to be made for games |
| `noi build --web` | Makes `dist-web`, a web page for any host of plain files |

- Run them in the folder with `noi.txt`. None of them asks questions.
- They exit with 0 when all went well. After `noi run`, it is NoirEngine's own exit code.
- A run without a window prints a line such as `hash 1273e8ca82fd5037`, made from the game's state at the end. The same game with the same input always gives the same one.
- Don't edit the fingerprints in `noi.txt`. Noi stops when a file doesn't match.
