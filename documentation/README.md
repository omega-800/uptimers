# documentation

## Main files

Main document: `./src/main.typ`

Project proposal standalone: `./src/project-proposal-standalone.typ`

Custom configuration: `./src/custom.typ`

## Devenv setup

### Easiest version

1. Install nix: https://nixos.org/download/
1. Change into this directory: `cd documentation`
1. Use the nix devshell to get all of the dependencies: `nix develop`
1. Develop the main document with preview: `make develop`

### Manual version

1. Install typst: https://github.com/typst/typst
1. Install typst-diff: https://github.com/alexanderkoller/typst-diff
1. Install GnuMake: https://www.gnu.org/software/make/manual/make.html
1. (Optional) Install zathura: https://github.com/pwmt/zathura
1. (Optional) Install typstyle: https://github.com/typstyle-rs/typstyle
1. (Optional) Install tinymist: https://github.com/Myriad-Dreamin/tinymist
1. Change into this directory: `cd documentation`
1. Develop the main document with preview: `make develop`

## Development

`make develop`: Opens the main document and watches it with typst

`make proposal`: Compiles the standalone proposal

`make doc_diff`: Creates a diff of the main document `HEAD` with git tag `typstdiff-base`
