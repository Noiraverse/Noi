# About this project

This is a library in [Noira](https://github.com/Noiraverse/Noira), a small language that you may not know. Run `noi guide` before you write code. It prints the whole language on one page and works without the internet.

- `libraries/NAME.na` is the library, and the only file that other people get.
- `main.na` uses it, to show and test it.
- `noi.txt` names the exact Noira version and the libraries that this one uses. [Noi](https://github.com/Noiraverse/Noi) gets them, so use `noi` and don't install Noira yourself.

| Command | What it does |
|---|---|
| `noi check` | Looks for mistakes in `main.na` and the library, and runs your tests |
| `noi test [FILE] [PART]` | Only runs tests: all of them, those in a file, or those with a part of a name |
| `noi run` | Builds `main.na` and starts it |
| `noi guide` | Prints the whole language on one page |
| `noi libraries` | Lists the libraries that you can add. Needs the internet |
| `noi add OTHER` | Adds a library that this one can then use with `use OTHER` |

- Your own files all begin with the same line, `FIRST_LINE`.
- Run them in the folder with `noi.txt`. None of them asks questions, and they exit with 0 when all went well.
- A test is a function such as `fn test_hello()`, with `expect(hello("you") == "Hello, you!")` in it. It can be in the library itself.
- Programs write the library's name in front, as in `NAME.hello()`. Inside of the library, its names have nothing in front.
- To share a version, push the project to a public GitHub repository and give it a tag such as `v1.0.0`. Others then add it with `noi add github.com/OWNER/REPOSITORY/libraries/NAME.na`. Never change a version after that, because Noi would refuse it. Make a new one.
- If you need more than the guide, [FEATURES.md](https://github.com/Noiraverse/Noira/blob/compiler-vVERSION/FEATURES.md) explains all of Noira, also what only libraries need. You can do without it.
