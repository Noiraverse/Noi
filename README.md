<p align="center"><img src="https://raw.githubusercontent.com/kynthesis/Noi/main/assets/logo/noi_logo.png" alt="Noi logo: a cream cat sitting inside a grey cube" width="320"></p>

# Noi

An open-source, AI-first package and environment manager for games, made for [Noira](https://github.com/kynthesis/Noira) and inspired by conda and Cargo. Designed for exact versions, zero activation and the same build on every computer.

Noi is written in Noira.

**Status:** early development. Noi makes and runs apps in Noira, with the exact Noira version and the libraries that each one needs. It can't make games for [NoirEngine](https://github.com/kynthesis/NoirEngine) yet or get outside libraries such as SDL3. The commands and the project file can still change.

## What it looks like

```
noi new app notes
cd notes
noi run
```

`noi new app notes` makes a folder `notes` with a small app, and gets the newest Noira. `noi run` builds the app and starts it:

```
Running the app (Noira 0.1.24)
Hello!
```

To use a library, add it with `noi add sha256` and write its name into `main.na`:

```
noira 1
use sha256

fn main()
  print(sha256("abc"))
```

The project's file `noi.txt` names the exact version of Noira and of each library. When someone else copies the project, `noi run` gets the same ones for them first. There is nothing to install or activate for each project.

## Install

There is no download yet, so you build Noi with Noira. Get [Noira 0.1.24](https://github.com/kynthesis/Noira/releases/tag/compiler-v0.1.24), clone this repository and run this in it:

```
noira build source/noi.na --out noi.exe
```

On Linux and Macs, leave out `.exe`. Put the program into a folder on your `PATH`. Noi keeps its downloads once for all projects, in `%LOCALAPPDATA%\noi` on Windows and in `~/.noi` on Linux and Macs.

Noi downloads with `curl`, which Windows and macOS already have. It looks for it in Windows' `System32` folder, or in `/usr/bin` on Linux and Macs.

## Commands

| Command | What it does |
|---|---|
| `noi new app NAME [VERSION]` | Makes an app in a new folder, with the newest Noira or the one you name. `noi new app .` uses the folder you're in |
| `noi add NAME [VERSION]` | Adds a library, the newest version or the one you name. Adding it again changes its version |
| `noi add noira [VERSION]` | Changes the project's Noira |
| `noi get` | Gets everything in `noi.txt` that isn't here yet |
| `noi run [FILE] [WORDS]` | Builds the app and starts it. It gets the words, and Noi ends with its exit code |
| `noi check [FILE]` | Looks for mistakes |
| `noi build [FILE]` | Builds the app into `build/`. It takes the options of `noira build`, such as `--for linux` |

Run them in the folder that has `noi.txt`. Without a file they take `main.na`. To remove a library, delete its line in `noi.txt` and its file.

Noi never asks a question, so scripts and AI agents can use every command. It exits with 1 when something is wrong and 2 when it doesn't know the words. If you mistype a command or a library, it suggests the closest name and stops. `noi new` also writes an `AGENTS.md`, which tells an AI agent how to work on the project.

`noi` calls [Noira](https://github.com/kynthesis/Noira)'s compiler `noira`, so you don't need that command yourself.

## The project file

```
noira 0.1.24
  windows 0c4a935241c2b60ca4a776f8c4affdada2a4e30b36f92d6e581e6a84d329c878
  linux c65cdebb3ea9be47ebaf680762c7e8d3d137a335e06f08fa555523ee038e836d
kind app
use sha256 0.0.5 from github.com/kynthesis/Noi/libraries/sha256.na sha256 0e5650df33c674cb04fe211353d49188a62cba2bff73e59e51623e18e7d610e0
```

Every version is exact, and nothing updates by itself. The long numbers are SHA-256 fingerprints. Noi writes one for each system that has this Noira. If a download has another fingerprint, Noi says so and doesn't use it.

A fingerprint shows that a file is still the one you added. It doesn't show that the code is harmless, so look at a library before you use it.

The libraries are ordinary files next to `noi.txt`, because that is where Noira looks for them. You can commit them or leave them to `noi get`. If you change one, Noi stops and leaves your version alone.

## Libraries

[packages.txt](https://github.com/kynthesis/Noi/blob/main/packages.txt) lists every name that `noi add` knows, so each name means one thing. There is one library so far:

| Name | What it does |
|---|---|
| [sha256](https://github.com/kynthesis/Noi/blob/main/libraries/sha256.na) | `sha256(text)` gives the SHA-256 of a text or a file's content |

Small official libraries are in [libraries/](https://github.com/kynthesis/Noi/tree/main/libraries) in this repository and have the same version numbers as Noi. Larger ones have a repository of their own.

A library doesn't have to be on the list. You can add any other one by its address:

```
noi add github.com/someone/games/physics.na
```

### Share your own

A library is one `.na` file in a public GitHub repository. Its name starts with a small letter and has only small letters, digits and `_`. Give each version a tag such as `v1.2.0`, and don't move a tag later, because Noi then refuses the changed file.

To put it on the list, open a pull request that adds one line to `packages.txt`, with the library's name, the word `lib` and its address:

```
physics lib github.com/someone/games/physics.na
```

The name has to be the file's name without `.na`, and the first to ask for a name gets it. The names of our own tools, such as `noira` and `noice`, are taken. We refuse names that look almost like one on the list, because people could get the wrong library by mistake.

The project file always keeps the full address, so a later change to the list doesn't affect projects that already have the library.

If a library uses another one, `noi add` tells you to add that too. All files of a program share their names, so two libraries that both have a function `load` don't work together yet.

## Tests

```
noira build tests/all.na --out all.exe
```

Then run `all.exe` with the full path of `noi.exe` and of a new folder. The tests need the internet. GitHub runs them on Windows, Linux and macOS for every change.

## What's next

1. A download, so that nobody has to build Noi first.
2. `noi new game` for NoirEngine and `noi new lib` for libraries.
3. Libraries in games, once Noira has `use` there.
4. Outside libraries such as SDL3, with the right file for each system.

## Sponsor

If Noi is useful to you, you can [sponsor its development on GitHub](https://github.com/sponsors/kynthesis).

## License

[Apache 2.0](https://github.com/kynthesis/Noi/blob/main/LICENSE)
