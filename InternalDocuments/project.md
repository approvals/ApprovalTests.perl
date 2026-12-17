# Project: Test::Approvals (ApprovalTests for Perl)

Test::Approvals is the Perl port of ApprovalTests, an assertion/verification library: it compares a received
result against an approved file and launches a diff reporter when they differ.

## Layout
- `lib/Test/Approvals.pm`: public API
- `lib/Test/Approvals/Core/`: `FileApprover`
- `lib/Test/Approvals/Namers/`: naming of approved/received files
- `lib/Test/Approvals/Reporters/`: diff tool reporters (most are Windows tools)
- `lib/Test/Approvals/Writers/`: `TextWriter`
- `t/`: tests (`*.t`), with `*.approved.txt` files next to them
- `bin/`: maintenance scripts (`criticizeall.pl`, `tidyall.pl`, `versionall.pl`)

## Build and test
- Build system: `Module::Build` (`Build.PL`); `perl Build.PL && ./Build && ./Build test`
- `run_tests.sh` installs Module::Build, builds, tests and installs.
- **Windows only**: `Build.PL` dies on any OS other than `MSWin32`, so tests don't run locally on macOS/Linux.
- CI: `.github/workflows/test.yml` runs `run_tests.sh` on `windows-latest` on push and monthly.
- Perl Critic config: `.perlcriticrc`; `t/critic.t` enforces it.
