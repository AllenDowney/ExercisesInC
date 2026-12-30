# ExercisesInC

C exercises that go with *Think OS* and *Head First C*. Markdown pages in `exercises/exNN/`, with starter code next to them; class examples in `examples/`; reading questions in `reading_questions/`.

- Check: `./check.sh` compiles everything in a temporary copy (needs GLib and pkg-config). CI runs it on every push and monthly.
- Many programs are incomplete or wrong on purpose (`ex02/stack.c`, `ex06/mem_errors.c`, `ex13/mem_errors.c`, every "TODO" or "FILL THIS IN"). Don't fix them, and don't commit answers.
- `private/` is ignored by git and holds unpublished files. Never commit anything from it.
- Tag `pre-refresh-2026` is the repo before the 2026 refresh. The default branch is `master`; don't rename it.
- The refresh followed the checklist in `~/GreenTeaPress/plans/workshops.md`; see Task 1 in `PROJECT_BOARD.md`.
