# Dotfiles

Unix dotfiles covering Git configuration, Bash aliases and functions, Bash
startup scripts, and prompt themes for Oh-My-Posh and Bash. Installed via a
symlink/copy installer and auto-discovered by GitHub Codespaces.

Dotfiles releases are pinned by version in the `docker-devcontainer` image
build — see <https://github.com/kieranpotts/docker-devcontainer>.

> [!IMPORTANT]
> The capitalized words REQUIRED, MUST, MUST NOT, RECOMMENDED, SHOULD,
> SHOULD NOT, OPTIONAL, and MAY are to be interpreted as described in
> [IETF RFC 2119](https://www.ietf.org/rfc/rfc2119.txt).

## Tech stack

- **POSIX `sh`** for the installer (`run/install`, `install.sh`).

- **Bash** for shell startup files and aliases/functions.

- **Oh-My-Posh** and a custom Bash prompt theme for the prompt.

- The **pre-commit** framework for commit-message validation.

## Project structure

- [**`dist/`**](./dist/) — "Global" dotfiles, symlinked as-is into the user's
  home directory. Not intended to be edited by the installed user.

- [**`home/`**](./home/) — "Local" templates — eg. `local.bashrc`,
  `local.gitignore` — copied into the home directory on first install and safe
  to edit thereafter.

- [**`run/install`**](./run/install) — The installer. Idempotent — safe to
  re-run after every `git pull`.

- [**`install.sh`**](./install.sh) — A thin wrapper delegating to `run/install`,
  kept at the repo root solely so GitHub Codespaces' dotfiles auto-discovery
  finds it.

- [**`docs/`**](./docs/) — User-facing documentation.

- [**`CHANGELOG.md`**](./CHANGELOG.md) — Release history.

## Tools

- **`make install`** — Install/re-install the dotfiles into the user's home
  directory. Safe to run multiple times.

- **`make version`** — Tag a release point. Interactive. Moves the
  `CHANGELOG.md` "Unreleased" entries under the new version, commits, and
  creates an annotated tag, without pushing.

- **`make format`** — Format the Markdown files, in place. To format only some
  files, run `./run/format <file>...` directly.

## Rules

- MUST keep `run/install` idempotent. It is documented as safe to re-run
  after every `git pull`.

- MUST NOT edit files under `dist/` expecting per-user customization. Use
  `home/` for anything meant to be locally editable after install.

- SHOULD update `docs/` alongside any change to installed behavior, since
  `docs/` is the only place installation/configuration/usage is documented.

- Agents SHOULD use `tmp/` at the repository root as their scratchpad. Create
  the directory as needed. Git ignores its contents.

## References

The following technical standards (TS) govern this project. Fetch and ingest
the relevant standards as-and-when required for the task at hand.

- [**TS-9: Version Control**](https://kieranpotts.com/standards/009/AGENTS.md)
- [**TS-11: Versioning**](https://kieranpotts.com/standards/011/AGENTS.md)
- [**TS-25: Technical Documentation**](https://kieranpotts.com/standards/025/AGENTS.md)
- [**TS-31: Unix Shells and POSIX Standards**](https://kieranpotts.com/standards/031/AGENTS.md)
- [**TS-32: Bash**](https://kieranpotts.com/standards/032/AGENTS.md)
