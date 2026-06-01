# M8 capstone — peer-review rubric (15 points)

Pass threshold: **11 / 15**.

| # | Criterion | Pts | Notes |
|---|---|---|---|
| 1 | Topic does **not** repeat the TMDB example | 1 | Different domain — avoid the exact movies-list app |
| 2 | At least **3 screens** | 1 | Each accessible from a clear UI affordance |
| 3 | Real data source (API or local DB) | 1 | Not hard-coded sample lists |
| 4 | One state-management stack used cleanly | 1 | Provider+ChangeNotifier **OR** flutter_bloc+Clean — not both mixed |
| 5 | `go_router` for navigation | 1 | Declarative tree, named routes preferred |
| 6 | Loading / error / empty states on every data screen | 1 | All three must be reachable; reviewer must trigger at least one |
| 7 | Responsive layout, no overflow | 1 | Try landscape + small phone + tablet |
| 8 | Light AND dark themes | 1 | Both must look intentional; not just "dark mode = inverted colours" |
| 9 | At least 5 unit tests | 1 | `flutter test` must pass |
| 10 | At least 1 widget test | 1 | Covers a meaningful flow |
| 11 | README with stack, run instructions, self-check | 1 | Anyone should be able to clone and run |
| 12 | Custom icon and splash | 1 | Not the default Flutter logo |
| 13 | Signed release APK | 1 | Verify with `keytool -printcert -jarfile` |
| 14 | Git history ≥ 10 meaningful commits | 1 | Squashed "wip" commits don't count |
| 15 | `flutter analyze` — zero warnings | 1 | `info`-level issues acceptable; `warning` / `error` are not |

## Bonus points (not counted toward 15)

- AI agent used during development, with a `prompts.md` attached
- Internationalisation (≥ 2 locales)
- Integration test
- Listed on Google Play (any track)

## What the student attaches

1. Public git repo URL
2. 2-4 minute video demo (one camera frame should show the IDE open)
3. Signed release APK
4. README with self-check against the table above
