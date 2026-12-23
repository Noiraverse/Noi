<p align="center"><img src="https://raw.githubusercontent.com/Noiraverse/Noi/main/assets/logo/noi_logo.png" alt="Noi logo: a cream cat sitting inside a grey cube" width="320"></p>

# Noi

An open-source, AI-first package and environment manager for programs, libraries and games, made for [Noira](https://github.com/Noiraverse/Noira) and inspired by conda and Cargo. Designed for exact versions, zero activation and the same build on every computer.

Noi is written in Noira.

**Status:** early development. Noi makes and runs apps in [Noira](https://github.com/Noiraverse/Noira), with the exact Noira version and the libraries that each one needs. It also makes games for [NoirEngine](https://github.com/Noiraverse/NoirEngine). It's for Windows and Linux on Intel and AMD processors. Games for Android need NoirEngine's source. The commands and the project file can still change.

## Install

On Windows, in PowerShell:

```
curl.exe -fLo "$env:LOCALAPPDATA\Microsoft\WindowsApps\noi.exe" https://github.com/Noiraverse/Noi/releases/latest/download/noi.exe
```

You can also download [noi.exe](https://github.com/Noiraverse/Noi/releases/latest/download/noi.exe) and double-click it. It asks before it installs itself.

On Linux with an Intel or AMD processor:

```
if [ "$(uname -sm)" = "Linux x86_64" ]; then sudo curl -fL --create-dirs -o /usr/local/bin/noi https://github.com/Noiraverse/Noi/releases/latest/download/noi && sudo chmod +x /usr/local/bin/noi; else echo "Noi for Macs and for ARM processors is paused for now."; fi
```

Noi for Macs and for ARM processors is paused for now, so new versions have no files for them and aren't tested there. The last version with files for them is [0.0.13](https://github.com/Noiraverse/Noi/releases/tag/v0.0.13).

Run the same line again to get a newer Noi. To remove it, delete that file and the folder with its downloads, `%LOCALAPPDATA%\noi` on Windows or `~/.noi` on Linux. Noi keeps each download there once for all projects.

To build Noi yourself, get [Noira 0.2.22](https://github.com/Noiraverse/Noira/releases/tag/compiler-v0.2.22), clone this repository and run `noira build main.na --out noi.exe` in it. On Linux, leave out `.exe`.

Noi downloads with `curl`, which Windows already has. It looks for it in Windows' `System32` folder, or in `/usr/bin` on Linux.

## What it looks like

```
noi new app notes
cd notes
noi run
```

`noi new app notes` makes a folder `notes` with a small app, and gets the newest Noira. `noi run` builds the app into the folder `build` and starts it, as `cargo run` does:

```
Running the app (Noira 0.2.22)
Hello!
```

To use a library, add it with `noi add sha256` and write its name into `main.na`:

```
use sha256

fn main()
  print(sha256.of("abc"))
```

Noi puts libraries into the folder `libraries` in your project. In your code, a library's name comes first, so two libraries can never clash.

The project's file `noi.txt` names the exact version of Noira and of each library. When someone else copies the project, `noi run` gets the same ones for them first. There is nothing to install or activate for each project.

## Games

```
noi new game pong
cd pong
noi run
```

This makes a small game and plays it in a window. Noi gets [NoirEngine](https://github.com/Noiraverse/NoirEngine) and the Noira that it was tested with. `main.scene` says what is in the game, and `main.na` has its rules. If you save either one while the game runs, the game changes right away.

`noi build` makes the folder `dist`, with the game for the system you're on. Give people the whole folder. `noi build --web` makes `dist-web`, which works on any web host that serves plain files. `noi add noirengine` gets a newer NoirEngine for the game.

On Linux, games need glibc 2.35 or later and the libraries `libasound2` and `libudev1`, which most desktops have. They are only tested without a window there so far.

Games can use libraries too, if those are made for games. Add one with `noi add` and write `use` and its name into `main.na`. [NoirEngine's guide to Noira](https://github.com/Noiraverse/NoirEngine/blob/main/docs/noira.md) says what such a library can do.

## Commands

| Command | What it does |
|---|---|
| `noi new app NAME [VERSION]` | Makes an app in a new folder, with the newest Noira or the one you name. `noi new app .` uses the folder you're in |
| `noi new game NAME [VERSION]` | Makes a game for NoirEngine, with the newest NoirEngine or the one you name. `noi new game .` takes a game that you already have in this folder |
| `noi new lib NAME [VERSION]` | Makes a library for other projects |
| `noi add NAME [VERSION]` | Adds a library, the newest version or the one you name. Adding it again changes its version |
| `noi add noira [VERSION]` | Changes the project's Noira |
| `noi get` | Gets everything in `noi.txt` that isn't here yet |
| `noi run [FILE] [WORDS]` | Builds the app and starts it. It gets the words, and Noi ends with its exit code |
| `noi check [FILE]` | Looks for mistakes, and runs the tests of an app or a library |
| `noi test [FILE] [PART]` | Only runs the tests: all of them, those in a file, or those with a part of a name |
| `noi build [FILE]` | Builds the app into `build/`. It takes the options of `noira build`, such as `--for linux` |
| `noi fix [FILE]` | Rewrites your program for a newer Noira. After `noi add noira`, `noi check` says when you need it. Add old libraries again with `noi add` |
| `noi libraries` | Lists the libraries that `noi add` knows by name |
| `noi guide` | Prints the whole language on one page, for AI agents above all |
| `noi outline [FILE] [NAME]` | Shows the files of a program, what is in one, or who uses a function |

Run them in the folder that has `noi.txt`. Without a file they take `main.na`. To remove a library, delete its line in `noi.txt` and its file.

Noi never asks a question, so scripts and AI agents can use every command. It exits with 1 when something is wrong, 2 when it doesn't know the words and 3 when `noi test` finds no tests. If you mistype a command or a library, it suggests the closest name and stops. `noi new` also writes an `AGENTS.md`, which tells an AI agent how to work on the project.

`noi` calls [Noira](https://github.com/Noiraverse/Noira)'s compiler `noira`, so you don't need that command yourself.

## The project file

```
noira 0.2.22
  windows 4ae02e4a94d7b5a033d420936bab2a3a8301a224f5b398f0dabb663b62bb28de
  linux ab520caa59dc52901b3106b76a845fdcb9e1989fa17b864beff6d080d17d0ee0
kind app
use sha256 0.0.22 from github.com/Noiraverse/Noi/libraries/sha256.na sha256 7e2af43191ab8aa4025a4563f6c154af412c29b3a0b9c080cf6a0062a13b2044
```

Every version is exact, and nothing updates by itself. The long numbers are SHA-256 fingerprints. Noi writes one for each system that has this Noira. If a download has another fingerprint, Noi says so and doesn't use it.

A fingerprint shows that a file is still the one you added. It doesn't show that the code is harmless, so look at a library before you use it.

The libraries are ordinary files in `libraries`, next to `main.na`, because that is where Noira looks for them. You can commit them or leave them to `noi get`. If you change one, Noi stops and leaves your version alone.

## Libraries

[packages.txt](https://github.com/Noiraverse/Noi/blob/main/packages.txt) lists every name that `noi add` knows, so each name means one thing. These are the libraries so far:

| Name | What it does |
|---|---|
| [sha256](https://github.com/Noiraverse/Noi/blob/main/libraries/sha256.na) | `sha256.of(text)` gives the SHA-256 of a text or a file's content |
| [bench](https://github.com/Noiraverse/Noi/blob/main/libraries/bench.na) | Times parts of a program in turns and compares them. The file begins with an example |
| [noice](https://github.com/Noiraverse/Noice) | Windows, buttons, text boxes and more for apps, on Windows and Linux. On Windows it gets SDL3 too. On Linux, install that yourself, on Ubuntu 26.04 with `sudo apt install libsdl3-0` |

Small official libraries are in [libraries/](https://github.com/Noiraverse/Noi/tree/main/libraries) in this repository and have the same version numbers as Noi. Larger ones have a repository of their own.

A library doesn't have to be on the list. You can add any other one by its address:

```
noi add github.com/someone/games/physics.na
```

### Share your own

`noi new lib physics` makes a project for a library, with a small program in `main.na` that shows and tests it. The library itself is `libraries/physics.na`.

A library is one `.na` file in a public GitHub repository. Its name starts with a small letter and has only small letters, digits and `_`. Give each version a tag such as `v1.2.0`, and don't move a tag later, because Noi then refuses the changed file.

A larger library can be a folder with several files. Put it into `libraries/physics/`, with `physics.na` as the file that programs use, and add its address with the folder in it, such as `github.com/someone/games/libraries/physics/physics.na`. Name the files in your `noi.txt`:

```
files libraries/physics: physics.na shapes.na
```

If it calls a library that isn't written in Noira, name that there too, with the SHA-256 of its archive and the files to take out of it:

```
library SDL3 3.4.22
  windows 274a51d063f1e66dc4a529af80e52e5f9de382be3f045b84f0560d76b277f417 SDL3.dll LICENSE.txt as SDL3-license.txt from https://github.com/libsdl-org/SDL/releases/download/release-3.4.22/SDL3-3.4.22-win32-x64.zip
```

`noi add` copies these lines into each project that needs them, and `noi run` and `noi build` put the files next to the program. This only works on Windows so far. A text such as a license needs a name that begins with the library's.

If your library needs a newer Noira than some projects have, say so in a line of its own at the top of the file. `noi add` then stops in a project with an older one and says what to do:

```
# Needs Noira 0.2.5 or newer.
```

To put it on the list, open a pull request that adds one line to `packages.txt`, with the library's name, the word `lib` and its address:

```
physics lib github.com/someone/games/physics.na
```

The name has to be the file's name without `.na`, and the first to ask for a name gets it. The names of our own tools, such as `noira` and `noice`, are taken. We refuse names that look almost like one on the list, because people could get the wrong library by mistake.

The project file always keeps the full address, so a later change to the list doesn't affect projects that already have the library.

If a library uses others, `noi add` gets those too. It reads their exact versions from the `noi.txt` in the main folder of the library's repository, so keep that file up to date with `noi add` there. If two libraries need different versions of the same one, Noi stops and tells you both.

## Tests

```
noira build tests/all.na --out all.exe
```

Then run `all.exe` with the full path of `noi.exe` and of a new folder. The tests need the internet. GitHub runs them on Windows and Linux for every change.

## Sponsor

If Noi is useful to you, you can [sponsor its development on GitHub](https://github.com/sponsors/kynthesis).

## License

[Apache 2.0](https://github.com/Noiraverse/Noi/blob/main/LICENSE)
