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
- Run `./build_and_test`. It only calls mise: `mise install` then `mise task run build_and_test`.
- `mise.toml` pins Perl and defines the tasks: `install_dependencies` (cpanm), `build` (`perl Build.PL && ./Build`),
  `test` (`./Build test`), and `build_and_test`.
- Runs on macOS and Linux. Windows isn't supported by mise's Perl (`skaji/relocatable-perl` has no Windows build);
  `Win32::Process` is only required on Windows.
- CI: `.github/workflows/test.yml` runs `build_and_test` on `ubuntu-latest` on push and monthly.
  `.github/workflows/test-macos.yml` does the same on `macos-latest`, kept separate because macOS runners are often
  unavailable and a job that never gets a runner is cancelled, which would fail the main build.
- Tests that use paths pick Windows or Unix paths based on `$^O`.
- Perl Critic config: `.perlcriticrc`; `t/critic.t` enforces it.
