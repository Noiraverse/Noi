# About this project

This is an app in [Noira](https://github.com/Noiraverse/Noira), a small language that you may not know. Read [what it can do](https://github.com/Noiraverse/Noira/blob/compiler-vVERSION/FEATURES.md) before you write code, above all the part "Programs". `main.na` is where the app starts, in `fn main()`.

`noi.txt` names the exact Noira version and the libraries. [Noi](https://github.com/Noiraverse/Noi) gets them, so use `noi` and don't install Noira yourself.

| Command | What it does |
|---|---|
| `noi check` | Looks for mistakes in `main.na` and the files it uses, and runs your tests |
| `noi run` | Builds the app and starts it. Words after `run` go to the app |
| `noi build` | Builds the app into `build/` and prints where it is |
| `noi guide` | Prints the whole language on one page |
| `noi fix` | Rewrites the app for a newer Noira, after `noi add noira` |
| `noi add LIBRARY` | Adds a library, which the app can then use with `use LIBRARY` and `LIBRARY.` in front of its names |

- Your own files all begin with the same line, `FIRST_LINE`.
- Run them in the folder with `noi.txt`. None of them asks questions.
- They exit with 0 when all went well. `noi run` exits with the app's own code once it has started.
- A test is a function such as `fn test_add()`, with `expect(add(1, 2) == 3)` in it. It can be in any `.na` file next to `main.na`.
- Mistakes are printed as `main.na:10:35: what is wrong`, with the line and the column. A program stops at its first syntax error, so check again after you fix one.
- Don't edit the fingerprints in `noi.txt` or the files in `libraries`. Noi stops when they don't match.
