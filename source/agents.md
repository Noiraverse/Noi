# About this project

This is an app in [Noira](https://github.com/kynthesis/Noira), a small language that you may not know. Read [what it can do](https://github.com/kynthesis/Noira/blob/compiler-vVERSION/FEATURES.md) before you write code, above all the part "Programs". `main.na` is where the app starts, in `fn main()`.

`noi.txt` names the exact Noira version and the libraries. [Noi](https://github.com/kynthesis/Noi) gets them, so use `noi` and don't install Noira yourself.

| Command | What it does |
|---|---|
| `noi check` | Looks for mistakes in `main.na` and the files it uses |
| `noi run` | Builds the app and starts it. Words after `run` go to the app |
| `noi build` | Builds the app into `build/` and prints where it is |
| `noi add NAME` | Adds a library, which the app can then use with `use NAME` |

- Run them in the folder with `noi.txt`. None of them asks questions.
- They exit with 0 when all went well. `noi run` exits with the app's own code once it has started.
- Mistakes are printed as `main.na:10:35: what is wrong`, with the line and the column. A program stops at its first syntax error, so check again after you fix one.
- Don't edit the fingerprints in `noi.txt` or the libraries that `noi add` got. Noi stops when they don't match.
