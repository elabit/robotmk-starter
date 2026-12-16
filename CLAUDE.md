# robotmk-starter

Robot Framework examples, templates, labs and OS-provisioning proofs for Robotmk (Synthetic Monitoring in Checkmk). Every user-facing folder is **generated**; the sources live in `_dev/`.

## Generated vs. source

| Output (generated, committed) | Source (edit here) |
|---|---|
| `examples/<name>/` | `_dev/_examples/<name>/` |
| `templates/<name>/` | `_dev/_templates/<name>/` |
| `labs/<name>/` | `_dev/_labs/<name>/` |
| `os/<slug>/` | `_dev/_os/<slug>/` (+ shared `_dev/_os_common/`, `_dev/_ansible/`) |

Make every change in the source, then regenerate with `task generate EXAMPLE=<name>` (the name matches across all content types; omit it to regenerate everything). Commit source and output together, including `.copier-answers.yml`. The `pre-push` hook runs `task generate` and refuses the push if the result differs from what is committed.

Each source is a Copier template: `copier.yml` (`_subdirectory: template`), `template/` (copied to the output), optional `README.partial.md` and `populate.yaml` next to `copier.yml`.

## Things the generator injects (do not author them in `template/`)

- **`conda.yaml` + versions table**: from `_dev/_environments/<RMKS_ENVIRONMENT>/`. The env name is also the RCC holotree space name.
- **`.devcontainer/`**: from `_dev/_devcontainers/<RMKS_DEVCONTAINER>/`: `desktop`, `headless`, `cmk25` (labs, Checkmk Pro 2.5), `cmk25-split`. Not set means no devcontainer.
  `cmk25-split` with `RMKS_CMK_ON_DEMAND=true` starts without the Checkmk container; the learner runs `cmk-start`. Port 5000 must stay out of `forwardPorts` (see `_dev/devcontainer.md`). `RMKS_RCC_PREBUILD=true` builds the RCC environment at codespace creation (`lab-oncreate`/`lab-postcreate`). Learner-facing lab docs follow ASD-STE100.
- **`README.md`**: `_dev/_shared/README.md.jinja` includes the source's `README.partial.md`. The partial sits next to `copier.yml`, not in `template/`, because Copier resolves includes from the source root. Labs include `how-to-run-lab.partial.md`; examples include `how-to-run.partial.md`. Templates have no partial and get no README.
- Both `RMKS_*` keys are read from `template/.env` (optional `VNC_RESOLUTION` for `desktop`).
- **os/**: works differently. There is no `.env`/RMKS convention. `devcontainer.json`/`ansible.cfg` are written by hand in the source; `oncreate.sh`/`postcreate.sh` are injected from `_dev/_os_common`; the base image comes from `<SLUG-UPPER>_IMAGE` in `versions.env` (the exception is rhel, which uses `RHEL_COMPAT_IMAGE`). `render_os_readme_partial.py` builds the README package list from `_dev/_ansible/roles/browser-deps/tasks/<family>.yml`, so edit the Ansible role, not the README.

Pipeline order: `inject_devcontainer → inject_env → copier copy → populate.py → cleanup`.

## Versions

`_dev/config/versions.env` is the only place where versions are pinned. To add a new key, add it there and also pass it as `--data` in both `generate-all.sh` and `generate-all.ps1`.

## populate.yaml

This file copies extra files or dirs (local, or a git repo at a branch/tag, never a SHA) into the output after Copier runs. `src` is relative to the repo root; `dst` is relative to the output dir. A directory target that already has content makes the run **fail**. Files overwrite unless you set `overwrite: false`. Full format: `_dev/generate.md`.

## Commands

```bash
task setup                       # once: copier into .venv, RCC binary, git hooks
task generate [EXAMPLE=<name>]   # regenerate
task test EXAMPLE=<name>         # run an examples/ suite via RCC
task shell EXAMPLE=<name>        # shell inside its RCC environment
```

`generate-all.sh` needs bash ≥ 4. On macOS it re-execs Homebrew bash, or fails with `brew install bash`.

## CI & automation

- `run-suites.yml` runs changed `examples/`, `templates/` and `os/` dirs (matrix os × suite) on `main`, `compat/**` and PRs. Labs are not tested in CI. Run it locally with `act` (see `_dev/ci.md`).
- `update-readme.yml` regenerates the root README tables between the `<!-- *-TABLE-START/END -->` markers using `.github/scripts/update_suite_table.py`. Descriptions come from the `Documentation` of the first `.robot` file, so edit that rather than the tables.
- `sync-examples.yml` mirrors examples, labs and os/ to `robotmk/example-<name>`, `robotmk/lab-<name>`, `robotmk/os-<slug>` after a green `Run Suites`. A push to `main` that changes `labs/**` syncs the labs at once, untested; `update-readme.yml` runs on it too.
- Commits follow Conventional Commits (release-please): `feat`, `fix`, `docs`, `chore`, `build`, `test`, `ops`, `refactor`, `perf`, `style`. `main` holds the newest dependency set; older combinations live on `compat/**` branches.

## Further docs (German)

`_dev/README.md` (index), `_dev/generate.md`, `_dev/devcontainer.md`, `_dev/rcc.md`, `_dev/ci.md`, `_dev/sync.md`. Some docs are out of date: the code (`generate-all.sh`, `.github/workflows/`) is authoritative.

`.agents/`, `_bmad/` and `_bmad-output/` are BMAD tooling and are gitignored. They are not part of the product.
