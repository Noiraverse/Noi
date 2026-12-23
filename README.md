<p align="center"><img src="https://raw.githubusercontent.com/kynthesis/Noi/main/assets/logo/noi_logo.png" alt="Noi logo: a cream cat sitting inside a grey cube" width="320"></p>

# Noi

An open-source, AI-first package and environment manager for games, made for [Noira](https://github.com/kynthesis/Noira) and inspired by conda and Cargo. Designed for exact versions, zero activation and the same build on every computer.

Noi is written in Noira.

**Status:** early development. Noi can get the Noira version that a project needs and libraries for Noira programs. It can't get outside libraries such as SDL3 yet, and games can't use libraries yet because Noira has no `use` in games. The commands and the project file will change.

## What it looks like

```
noi new
noi add sha256
noi build main.na
```

`noi new` writes a file `noi.txt` that names the newest Noira. `noi add` gets a library and adds it to that file. `noi build` starts the project's own Noira, so you don't have to install Noira or switch between versions.

Now `main.na` can use the library:

```
noira 1
use sha256

fn main()
  print(sha256("abc"))
```

When someone else copies the project, `noi build main.na` reads `noi.txt` and gets the same Noira and the same libraries for them first.

## Install

There is no download yet, so you build Noi with Noira. Get [Noira 0.1.0](https://github.com/kynthesis/Noira/releases/tag/compiler-v0.1.0), clone this repository and run this in it:

```
noira build source/noi.na --out noi.exe
```

On Linux and Macs, leave out `.exe`. Put the program into a folder of its own that you can write to, and add that folder to your `PATH`. Noi keeps its downloads next to itself in `noi-files`, once for all projects.

Noi downloads with `curl`, which Windows and macOS already have. It looks for it in `C:\Windows\System32`, or in `/usr/bin` on Linux and Macs.

## Commands

| Command | What it does |
|---|---|
| `noi new [VERSION]` | Starts a project in this folder, with the newest Noira or the one you name |
| `noi add LIBRARY [VERSION]` | Gets a library, the newest version or the one you name. Adding it again changes its version |
| `noi get` | Gets everything in `noi.txt` that isn't here yet |
| `noi check`, `run`, `build`, `components` | Does the same as `noi get`, then starts the project's Noira with these words |

Run them in the folder that has `noi.txt`. To remove a library, delete its line in `noi.txt` and its file.

## The project file

```
noira 0.1.0
  windows 6c1116b9436083e7640bfd8ba0da2e21dedb1bfec3b9b15ee6b3dc6fba8428bc
  linux e631ba29f2be0fc9ccade10d6b82d5a0e8d66b772773065087d8acc7a70575a2
use sha256 0.0.5 from github.com/kynthesis/Noi/libraries/sha256.na sha256 0e5650df33c674cb04fe211353d49188a62cba2bff73e59e51623e18e7d610e0
```

Every version is exact, and nothing updates by itself. The long numbers are SHA-256 fingerprints. `noi new` writes one for each system that has this Noira. If a download has another fingerprint, Noi says so and doesn't use it.

A fingerprint shows that a file is still the one you added. It doesn't show that the code is harmless, so look at a library before you use it.

The libraries are ordinary files next to `noi.txt`, because that is where Noira looks for them. You can commit them or leave them to `noi get`. If you change one, Noi stops and leaves your version alone.

## Libraries

[packages.txt](https://github.com/kynthesis/Noi/blob/main/packages.txt) lists the libraries that `noi add` knows by name. There is one so far:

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

To put it on the list, open a pull request that adds one line to `packages.txt`, with the library's name and its address:

```
physics github.com/someone/games/physics.na
```

The name has to be the file's name without `.na`, and the first to ask for a name gets it. We refuse names that look almost like one on the list, because people could get the wrong library by mistake.

The project file always keeps the full address, so a later change to the list doesn't affect projects that already have the library.

If a library uses another one, `noi add` tells you to add that too. All files of a program share their names, so two libraries that both have a function `load` don't work together yet.

## Tests

```
noira build tests/all.na --out all.exe
```

Then run `all.exe` with the full path of `noi.exe` and of a new folder. The tests need the internet. GitHub runs them on Windows, Linux and macOS for every change.

## What's next

1. A download, so that nobody has to build Noi first.
2. Libraries in games, once Noira has `use` there.
3. Outside libraries such as SDL3, with the right file for each system.

## Sponsor

If Noi is useful to you, you can [sponsor its development on GitHub](https://github.com/sponsors/kynthesis).

## License

[Apache 2.0](https://github.com/kynthesis/Noi/blob/main/LICENSE)
