# Agent instructions for this repository

Throwaway repository for wheelhouse's live tests. Anything goes, but keep it simple.

- `greet.sh` is the demo program; `test.sh` holds its tests. Run `bash test.sh` before committing.
- Bash only, no dependencies.
- Work on a `<type>/<slug>` branch and open a PR whose title is a conventional commit and whose body says `Closes #<n>`. CI runs `test.sh` on every PR.
