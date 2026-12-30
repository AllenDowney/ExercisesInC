# ExercisesInC project board

Numbered tasks with permanent numbers; add new tasks at the end.

## Task 1: 2026 refresh

**Status:** Done except the open items below (2026-12-30)

**Guide:** `~/GreenTeaPress/plans/workshops.md`, "Refresh checklist", adapted: that checklist is for notebook workshops, and this repo is C programs and Markdown.

**Decisions** (Allen, 2026-12-30): maintain the repo; keep unpublished files unpublished (in `private/`, ignored by git); revise the text lightly for people studying on their own, keeping the *Head First C* references.

- [x] 0. Set up: tag `pre-refresh-2026`; `CLAUDE.md`
- [x] 1. Everything compiles with GCC 13 in GNU C17 and C23 modes. Removed `examples/lock/mutex.c` and `mutex.h`, an unfinished version of `pmutex.c` that didn't compile
- [x] 2. `check.sh` compiles every program and builds the Makefile targets; GitHub Actions runs it on every push and monthly
- [x] 3. Colab: not applicable
- [x] 4. Text: typos, dead links, class-only instructions, and dated tools (Atom, Valkyrie, Python 2). `newshound.c` now uses Python 3 and the current New York Times feed addresses; `wiki_client.c` gets a valid reply
- [x] 5. README: who it's for, table of exercises, what to install, how to compile, license
- [x] 6. Description and topics. No separate site: GitHub shows the Markdown, and there are no notebooks
- [ ] 7. Tag `2026-refresh` after Allen's review

### Open items

- [ ] Licenses disagree: `LICENSE` is MIT, but many file headers say CC BY-SA 3.0 and a few say GPLv3. The README says the header applies where there is one. Changing Allen's own files to MIT would match the other repos
- [ ] ex05 lists bitfields in its title but has no exercise on them
- [ ] ex12: `barrier.c`, `read_write.c` and `beer.c` have starter code but aren't mentioned in the text
- [ ] ex01 and others depend on *Head First C* page numbers, so readers without the book can't do every step
