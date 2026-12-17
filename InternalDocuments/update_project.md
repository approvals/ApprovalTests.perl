# Update Project

Checklist for bringing an old repo up to date. Commit each step on its own, with `tools/create-commit-message.sh`.

## Agent setup
- [ ] Copy `AGENTS.md`, `tools/create-commit-message.sh`, `InternalDocuments/commit_notation.md` from the AiInLegacyCode kit
- [ ] Write `InternalDocuments/project.md`: what it is, layout, how to build and test, CI

## Diagnose CI
- [ ] Read the latest failed run (`gh run view --log-failed`, plus annotations)
- [ ] Note the root cause before changing anything

## Build with mise
- [ ] Add `mise.toml`: pin the language version, define tasks (install dependencies → build → test → `build_and_test`)
- [ ] Replace the old test script with `build_and_test`, which only calls mise (`mise install`, `mise task run build_and_test`); see ApprovalTests.Python
- [ ] Check mise supports the language on every OS you need (Perl: no Windows)
- [ ] Run `./build_and_test` locally until green

## Cross-platform
- [ ] Remove OS-only guards from the build
- [ ] Make OS-only dependencies conditional and load them lazily
- [ ] Make tests pick paths per OS instead of hardcoding them
- [ ] Skip tests that need things CI lacks (clipboard, display)

## CI
- [ ] Workflow: `actions/checkout` → `jdx/mise-action` → `./build_and_test`
- [ ] Put macOS in its own workflow: unavailable runners cancel the job and would fail the main build
- [ ] Push, watch each OS, fix, repeat until the main build is green
- [ ] Update `InternalDocuments/project.md` with the new build and CI

## Upstream
- [ ] File gaps you hit with the tool's maintainers (check their templates: mise wants Discussions for ideas)
- [ ] Sign it "Written on behalf of Llewellyn by Claude."
