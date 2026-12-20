# AI Agent Instructions

<!-- repo-role:start -->

This repository is an initialized Home Assistant integration, not the upstream blueprint template.

<!-- repo-role:end -->

This document provides guidance for AI coding agents working on this Home Assistant custom integration project.

## Project Overview

This is a Home Assistant custom integration that was generated from a blueprint template. The integration follows Home Assistant Core development patterns and quality standards.

**Integration details:**

- **Domain:** `ksenia`
- **Title:** Ksenia Lares
- **Repository:** amg0/ha_ksenia

## Agent Skills

| Working on                                             | Procedure                                                                                                                                                                       | Style rules (`.agents/instructions/`)                                                                |
| ------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| an entity platform or an individual entity             | `haci-entity-platform` (plugin `haci-build`)                                                                                                                                    | `blueprint.entities`, `haci.entities`                                                                |
| a service action                                       | `haci-service-action` (plugin `haci-build`)                                                                                                                                     | `blueprint.service_actions`, `blueprint.services_yaml`, `haci.service-actions`, `haci.services-yaml` |
| config flow, options, reauth, reconfigure, discovery   | `haci-config-flow` (plugin `haci-build`)                                                                                                                                        | `blueprint.config_flow`, `haci.config-flow`                                                          |
| the coordinator, the API client, runtime debugging     | `haci-coordinator-debug` (plugin `haci-build`)                                                                                                                                  | `blueprint.coordinator`, `haci.coordinator`                                                          |
| the development instance: start, restart, `script/ha`  | [`blueprint-dev-instance`](.agents/skills/blueprint-dev-instance/SKILL.md)                                                                                                      | —                                                                                                    |
| translations, `icons.json`                             | `haci-translations` (plugin `haci-build`)                                                                                                                                       | `blueprint.translations`, `haci.translations`                                                        |
| what users see: states, attributes, options, help text | `haci-user-experience` (plugin `haci-build`)                                                                                                                                    | —                                                                                                    |
| tests                                                  | `haci-testing` (plugin `haci-quality`)                                                                                                                                          | `blueprint.tests`, `haci.tests`                                                                      |
| repair issues and flows                                | `haci-breaking-changes` (plugin `haci-quality`)                                                                                                                                 | `blueprint.repairs`, `haci.repairs`                                                                  |
| anything that could break existing installs            | `haci-breaking-changes` (plugin `haci-quality`)                                                                                                                                 | —                                                                                                    |
| a Quality Scale audit or pre-release review            | `haci-quality-review` (plugin `haci-quality`)                                                                                                                                   | —                                                                                                    |
| deprecation warnings, verifying an API is current      | `haci-modern-apis` (plugin `haci-quality`)                                                                                                                                      | —                                                                                                    |
| recording or superseding an architectural decision     | [`blueprint-decisions`](.agents/skills/blueprint-decisions/SKILL.md)                                                                                                            | —                                                                                                    |
| lessons from bugs and corrections, project skills      | [`blueprint-lessons`](.agents/skills/blueprint-lessons/SKILL.md)                                                                                                                | —                                                                                                    |
| commit messages, versioning, changelog, release notes  | [`blueprint-release`](.agents/skills/blueprint-release/SKILL.md)                                                                                                                | `blueprint.commit-message`                                                                           |
| publishing in the Marketplace                          | `haci-marketplace` (plugin `haci-publish`); this repository's release path: [`blueprint-release`](.agents/skills/blueprint-release/SKILL.md#publishing-in-the-marketplace-here) | —                                                                                                    |
| validation scripts, dependencies, hooks, template sync | [`blueprint-tooling`](.agents/skills/blueprint-tooling/SKILL.md)                                                                                                                | `blueprint.shell`                                                                                    |
| blueprint changes the template sync cannot deliver     | [`blueprint-update`](.agents/skills/blueprint-update/SKILL.md)                                                                                                                  | —                                                                                                    |
| `manifest.json`                                        | `haci-config-flow` (plugin `haci-build`)                                                                                                                                        | `blueprint.manifest`, `haci.manifest`                                                                |
| diagnostics                                            | `haci-coordinator-debug` (plugin `haci-build`)                                                                                                                                  | `blueprint.diagnostics`, `haci.diagnostics`                                                          |
| any Python, YAML, JSON or Markdown file                | —                                                                                                                                                                               | `blueprint.python`, `.yaml`, `.json`, `.markdown`                                                    |
| commenting any file, in any syntax                     | —                                                                                                                                                                               | `blueprint.comments`                                                                                 |

Two one-time skills exist for a fresh repository and remove themselves as their final step:
[`blueprint-scaffold`](.agents/skills/blueprint-scaffold/SKILL.md) (turn the template into an integration for one real
device) and [`blueprint-import`](.agents/skills/blueprint-import/SKILL.md) (migrate an existing integration in).

### Agent plugins

Home Assistant knowledge and working habits that a developer may want to turn off ship as plugins from
[ha-custom-integration-skills](https://github.com/jpawlowski/ha-custom-integration-skills), pinned to the major tag `v1` in
`.claude/settings.json`, `.github/copilot/settings.json`, `.codex/config.toml` and the OpenCode catalog URLs in
`opencode.json`; `script/setup/bootstrap` installs them. Interviewing and planning are `haci-grill` and
`haci-planning` (plugin `haci-plan`), the review pass is `haci-change-review` (`haci-review`), building is
`haci-entity-platform`, `haci-service-action`, `haci-config-flow`, `haci-translations`, `haci-user-experience` and
`haci-coordinator-debug` (`haci-build`), testing, current APIs, breaking changes and the Quality Scale audit are
`haci-testing`, `haci-modern-apis`, `haci-breaking-changes` and `haci-quality-review` (`haci-quality`), publishing is
`haci-marketplace` (`haci-publish`), and backlog triage is `haci-issue-triage` with the autonomous `haci-issues` run
(`haci-triage`, off by default). A skill's rules reach the files they govern as
`.agents/instructions/haci.*.instructions.md`, which `script/haci-vendor` copies from the release that tag points at,
and the weekly haci Rules Update pull request keeps current — never edit them by hand.
A plugin that is turned off leaves its task to the developer's own way of doing it. Those skills know no repository;
this one gives them:

| They ask for      | Here                                                                                                     |
| ----------------- | -------------------------------------------------------------------------------------------------------- |
| the gates         | `script/lint`, `script/type-check`, `script/test`, `script/hassfest`; check mode `script/check`          |
| a second review   | `script/second-review --brief <the skill's references/reviewer-brief.md>`                                |
| the scratch path  | `.agents/scratch/` — gitignored, plans in `.agents/scratch/plans/`                                       |
| decision records  | `docs/development/decisions/`, with [`blueprint-decisions`](.agents/skills/blueprint-decisions/SKILL.md) |
| breaking changes  | _Breaking Changes_ below                                                                                 |
| posting on GitHub | [`AI_POLICY.md`](AI_POLICY.md)                                                                           |

**Critical files**, where a review miss costs most: everything on the breaking-changes list and the config entry's
`VERSION` and migration; the config flow's auth and reauth steps, diagnostics and their redaction, anything that logs a
payload; `manifest.json` → `requirements`; `.agents/hooks/`, the agent settings, `.devcontainer/`,
`.vscode/tasks.json`, `.pre-commit-config.yaml`, `.github/workflows/`, `.github/actions/`, `script/push-gate`, the
release scripts and `release-please-config.json`; and text that governs what an agent may do — this file, `CLAUDE.md`,
`AI_POLICY.md`.

**Key directories:**

- `custom_components/ksenia/` - Main integration code
- `config/` - Home Assistant configuration for local testing
- `tests/` - Unit and integration tests
- `script/` - Development and validation scripts

**Local Home Assistant instance:**

**Always use the project's scripts** — do NOT craft your own `hass`, `pip`, `pytest`, or similar commands. The scripts handle environment setup, virtual environments, port management, and cleanup that raw commands miss. Agents that bypass scripts frequently break.

**CLI tools everywhere:** `mise.toml` pins Python, `uv`, `fd`, `jq`, `rg`, `shellcheck`, `shfmt` and `yq`
for the dev container, CI, a local machine and cloud sessions alike, and every `script/*` applies `mise env` itself —
those tools and the Home Assistant venv, which `mise.toml` names, ahead of everything else on `PATH`. A tool the
scripts need goes into `mise.toml` — this integration's own into `.config/mise/conf.d/project.toml`, which template
sync leaves alone — not into the dev container's apt list. `yq` is the Mike Farah variant (`yq eval` syntax). `yq -p json -o props`
flattens JSON into greppable `path = value` lines — `script/ha diagnostics | yq -p json -o props | rg <key>` gives
the value and its path without pulling the whole document into context.

**Only in the dev container:** `fzf`, `hyperfine` and `mlr` (from `mise.devcontainer.toml`), `http`, `ipython`,
`jo`, `sponge` and `sqlite3` (from apt). The scripts take `yamllint` from the venv. `git-delta`, `httpie` and `miller`
also resolve there. Outside the container, check before relying on any of them.

`bat`, `delta`, `eza` and `tree` are installed for the developer's terminal, not for you — they format output rather
than reduce it, and buy you nothing.

**Start Home Assistant:**

```bash
./script/develop
```

**Force restart (when HA is unresponsive or port conflicts):**

```bash
pkill -f "hass --config" || true && pkill -f "debugpy.*5678" || true && ./script/develop
```

- Kills any existing instance (hass + debugpy on port 5678) and starts fresh
- Avoids state confusion and port conflicts

**When to restart:** After modifying Python files, `manifest.json`, `services.yaml`, translations, or config flow changes

**Reading logs:**

- Live: Terminal where `./script/develop` runs
- File: `config/home-assistant.log` (most recent), `config/home-assistant.log.1` (previous)

**Adjusting log levels:**

- Integration logs: `custom_components.ksenia: debug` in `config/configuration.yaml`
- You can modify log levels when debugging - just restart HA after changes

**Context-specific instructions:**

If you're using GitHub Copilot, path-specific instructions in `.github/instructions/*.instructions.md` provide additional guidance for specific file types (Python, YAML, JSON, etc.). This document serves as the primary reference for all agents.

**Other agent entry points:**

- **Claude Code:** See [`CLAUDE.md`](CLAUDE.md) (pointer to this file)
- **Gemini:** See [`GEMINI.md`](GEMINI.md) (pointer to this file)
- **GitHub Copilot:** See [`.github/copilot-instructions.md`](.github/copilot-instructions.md) (compact version of this file)

## Working With Developers

**For workflow basics (small changes, translations, tests, session management):** See `.github/copilot-instructions.md` for quick-reference guidance.

### When Instructions Conflict With Requests

If a developer requests something that contradicts these instructions:

1. **Clarify the intent** - Ask if they want you to deviate from the documented guidelines
2. **Confirm understanding** - Restate what you understood to avoid misinterpretation
3. **Suggest instruction updates** - If it reflects a permanent change of approach — a correction given a second time, or with "always", "never" or "from now on" — offer to record it in the repository, never only in your own memory, which a parallel session or another agent would not see ([`blueprint-lessons`](.agents/skills/blueprint-lessons/SKILL.md)).
4. **Proceed once confirmed** - Follow the developer's explicit direction after clarification

### Maintaining These Instructions

**This project was recently initialized from a template.** Instructions should evolve as the project matures:

- Refine guidelines based on actual project needs
- Remove outdated rules that no longer apply
- Consolidate redundant sections to prevent bloat
- Keep files focused - Move architectural decisions to `docs/development/`

**Propose updates when:**

- You notice repeated deviations from documented patterns
- Instructions become outdated or contradict actual code
- New patterns emerge that should be standardized

### Documentation vs. Instructions

**Three types of content with clear separation:**

1. **Agent Instructions** - How AI should write code (`.github/instructions/`, `AGENTS.md`)
2. **Developer Documentation** - Architecture and design decisions (`docs/development/`)
3. **User Documentation** - End-user guides (`docs/user/`)

**AI Planning:** Use `.agents/scratch/` for temporary notes (never committed)

**Decisions** are records in `docs/development/decisions/`, one file each. Read its `README.md` index before a choice
that is hard to reverse, and a record only when its decision is the one at hand — never load the records by a glob or
an import. What a decision obliges lives as a rule in an instructions file or here, ending in a `Source:` line
([`blueprint-decisions`](.agents/skills/blueprint-decisions/SKILL.md)).

**Rules:**

- ❌ **NEVER** create random markdown files in code directories
- ❌ **NEVER** create documentation in `.github/` unless it's a GitHub-specified file
- ✅ **ALWAYS ask first** before creating permanent documentation
- ✅ **Prefer module docstrings** over separate markdown files

See `.github/copilot-instructions.md` for detailed documentation strategy.

### Commits, branches and pull requests

- **Never commit automatically** — only on an explicit request. A previous request is not standing permission; each
  commit needs a fresh instruction.
- **Push only when asked** — for a push or a pull request. Otherwise never ask about pushing; the developer handles
  `git push`.
- **One branch per change**, named `<type>/<short-kebab>` (`feat/release-zip-asset`), branched from current `main`;
  never commit on `main`. Do not rename a branch whose pull request is open, and do not reuse one after it was merged.
- **One logical change per pull request.** An unrelated fix, a drive-by refactor or a dependency bump is a pull request
  of its own: a squash merge makes each pull request one changelog line and one unit to revert.
- **Force push only with `--force-with-lease`**, only on your own branch that nobody else has pulled, and only when
  the developer asked for the push.
- **Work reaches `main` through a pull request**, where `script/setup/github` applied the `main` ruleset. Squash is
  the default, and the pull request's title becomes the commit, so it follows the same format as a commit subject.
  Rebase only a pull request whose commits each pass the _Check each commit_ step, and only when the developer asks.
- **A pull request still being worked on is a draft** (`gh pr create --draft`). CI skips drafts, so pushes to it cost
  no Actions minutes; mark it ready (`gh pr ready`) once `script/lint`, `script/type-check` and `script/test` pass
  locally — that is what starts the checks.
- Updating a branch from `main`, conflicts, splitting mixed work and stacked pull requests:
  [`blueprint-release/references/branches-and-pull-requests.md`](.agents/skills/blueprint-release/references/branches-and-pull-requests.md).
- When a task completes and the developer moves on, offer a commit message based on the work done.
- Format: [Conventional Commits](https://www.conventionalcommits.org/), enforced by the commitlint hook — see
  `.github/instructions/blueprint.commit-message.instructions.md`.

## Custom Integration Flexibility

**This is a CUSTOM integration, not a Home Assistant Core integration.** While we follow Core patterns for quality and maintainability, we have more flexibility in implementation decisions:

**Third-party libraries (PyPI):**

- ✅ Prefer existing PyPI libraries when maintained and fit the use case
- ✅ Build custom API client when:
  - Device/service uses simple REST API or GraphQL (HTTP, JSON)
  - Available libraries are unmaintained, bloated, or poorly designed
  - Using aiohttp + json is more maintainable than a framework

**Decision process:**

1. Research available libraries (PyPI, GitHub)
2. Evaluate: Maintained? Async? Well-documented? Dependency footprint?
3. Consider protocol: Simple REST → aiohttp; Complex OAuth2 → library; Standard (MQTT) → industry library
4. Record the outcome as a decision record in [`docs/development/decisions/`](docs/development/decisions/README.md)

**Quality Scale expectations:**

As an AI agent, **aim for Silver or Gold Quality Scale** when generating code:

- ✅ **Always implement:** Type hints, async patterns, proper error handling, service registration in `async_setup()`, diagnostics with `async_redact_data()`, device info
- 🎯 **When applicable:** Config flow with validation, reauth flow, discovery support, repair flows
- 📋 **Can defer:** Multiple config entries, advanced discovery, YAML import, extensive test coverage

**Developer expectation:** Generate production-ready code. Implement HA standards with reasonable effort.

**Other flexibility:** Discovery can be added later; breaking changes allowed with documentation; experimental features acceptable.

## Code Style and Quality

**Python:** 4 spaces, 120 char lines, double quotes, full type hints, async for all I/O

**YAML:** 2 spaces, modern HA syntax (no legacy `platform:` style)

**JSON:** 2 spaces, no trailing commas, no comments

**Validation:** Run `script/check` before committing (runs type-check + lint + spell)

**hassfest validation:** Run `script/hassfest` to validate against Home Assistant standards

- Validates manifest.json, translations, services.yaml, and integration structure
- Uses official Home Assistant Core validation scripts locally
- First run downloads ~27 MB, subsequent runs are fast with `--no-update`

**For comprehensive standards, see:**

- `.github/instructions/blueprint.python.instructions.md` - Python patterns, imports, type hints
- `.github/instructions/blueprint.yaml.instructions.md` - YAML structure and HA-specific patterns
- `.github/instructions/blueprint.json.instructions.md` - JSON formatting and schema validation
- `.github/instructions/blueprint.shell.instructions.md` - Shell script style, shfmt, shellcheck

**GitHub Copilot users:** These instruction files are automatically provided based on file type.

## Project-Specific Rules

### Integration Identifiers

This integration uses the following identifiers consistently:

- **Domain:** `ksenia`
- **Title:** Ksenia Lares
- **Class prefix:** `KseniaLares`

**When creating new files:**

- Use the domain `ksenia` for all DOMAIN references
- Prefix all integration-specific classes with `KseniaLares`
- Use "Ksenia Lares" as the display title
- Never hardcode different values

### Integration Structure

**Package organization (DO NOT create other packages):**

- `api/` - API client and exceptions
- `coordinator/` - Data update coordinator
- `config_flow_handler/` - Config flow, options, validators, schemas
  - `validators/*.py` - Config flow validation functions
  - `schemas/*.py` - Data schemas for config flow steps
- `entity/` - Base entity classes
- `entity_utils/` - Entity-specific helpers (device_info, state formatting)
- `[platform]/` - Entity platforms (sensor, switch, etc.)
- `service_actions/` - Service action implementations
- `utils/` - Integration-wide utilities (string helpers, general validators)

**Do NOT create:**

- `helpers/`, `ha_helpers/`, or similar packages - use `utils/` or `entity_utils/` instead
- `common/`, `shared/`, `lib/` - use existing packages above
- New top-level packages without explicit approval

**Key patterns:**

- Entities → Coordinator → API Client (never skip layers)
- Each platform in own directory with `__init__.py`
- One entity class per file for clarity
- Individual entity classes in separate files (e.g., `air_quality.py`)
- Entity metadata comes from `EntityDescription` + `translation_key` — never a hardcoded `name=` or `icon=`. The narrow exceptions are listed in `blueprint.entities`.

**Code organization principles:**

- Keep files focused (200-400 lines per file)
- One class per file for entity implementations
- Split large modules into smaller ones when needed

**For detailed patterns, see:**

- `.github/instructions/blueprint.entities.instructions.md` - Entity platform patterns
- `.github/instructions/blueprint.coordinator.instructions.md` - Coordinator implementation
- `.github/instructions/blueprint.api.instructions.md` - API client patterns

### Device Info

All entities should provide consistent device info via the base entity class (manufacturer, model, serial number, configuration URL, firmware version).

### Integration Manifest

**Key fields in `manifest.json`:**

**integration_type** (CRITICAL):

- `hub` - Gateway to multiple devices/services (e.g., Philips Hue bridge)
- `device` - Single device per config entry (e.g., ESPHome device)
- `service` - Single service per config entry (e.g., DuckDNS)
- `helper` - Helper entity (e.g., input_boolean, group)
- `virtual` - Points to another integration/IoT standard (not for custom integrations)

**Rule:** Hub vs Service/Device is defined by nature: Hub = gateway to multiple devices/services; Service/Device = one per config entry.

**quality_scale:**

- Required for Core integrations (minimum `bronze`)
- Optional for custom integrations (not displayed in HA UI)
- Levels: `bronze`, `silver`, `gold`, `platinum`, `internal`
- If included, serves as self-documentation of code quality goals
- See [Integration Quality Scale](https://developers.home-assistant.io/docs/core/integration-quality-scale)

**iot_class:**

- `cloud_polling`, `cloud_push`, `local_polling`, `local_push`, `assumed_state`, `calculated`

**dependencies vs after_dependencies:**

- `dependencies` - Required, integration won't load without them
- `after_dependencies` - Optional, waits if configured

**Discovery methods:** `bluetooth`, `dhcp`, `homekit`, `mqtt`, `ssdp`, `usb`, `zeroconf`

- Define matchers in manifest
- Requires corresponding `async_step_<method>()` in config flow
- Unique ID required for discovery

**single_config_entry:** Set `true` to allow only one config entry per integration

See `.github/instructions/blueprint.manifest.instructions.md` for comprehensive manifest documentation.

### Config Flow Best Practices

**Reserved step names:**

- Discovery: `bluetooth`, `dhcp`, `homekit`, `mqtt`, `ssdp`, `usb`, `zeroconf`
- System: `user`, `reauth`, `reconfigure`, `import`

**Unique ID requirements (CRITICAL):**

- Acceptable: Serial number, MAC address, device ID, account ID
- Unacceptable: IP address, device name, hostname, URL

**Reconfigure vs Reauth:**

- `reconfigure` - Change config data (host, settings)
- `reauth` - Handle expired credentials

**Config entry migration:**

- Define `VERSION` and `MINOR_VERSION` in ConfigFlow
- Implement `async_migrate_entry()` in `__init__.py`
- Update entry with `hass.config_entries.async_update_entry()`
- Return `False` to reject downgrades

**Scaffold commands:**

```bash
python3 -m script.scaffold config_flow_discovery  # Discoverable, no auth
python3 -m script.scaffold config_flow_oauth2     # OAuth2 flow
```

## Home Assistant Patterns

**Config flow:**

- Implement in `config_flow_handler/` package
- Use `probatio` (`import probatio`) for all schema validation — `voluptuous` was replaced by `probatio` in Home Assistant 2026.9+ (reference: <https://probatio.frenck.dev/llms.txt>)
- Support user setup, discovery, reauth, reconfigure
- Always set unique_id for discovered entries

See `.agents/instructions/blueprint.config_flow.instructions.md` for comprehensive patterns.

**Service actions:**

- Define in `services.yaml` with full descriptions (legacy filename)
- Implement handlers in `service_actions/` directory
- **Register in `async_setup()`** - NOT in `async_setup_entry()` (Quality Scale!)
- Format: `<integration_domain>.<action_name>`

See `.github/instructions/blueprint.service_actions.instructions.md` for service patterns.

**Coordinator:**

- Entities → Coordinator → API Client (never skip layers)
- Raise `ConfigEntryAuthFailed` (triggers reauth) or `UpdateFailed` (retry)
- Use `async_config_entry_first_refresh()` for first update

See `.github/instructions/blueprint.coordinator.instructions.md` and `.github/instructions/blueprint.api.instructions.md` for details.

**Entities:**

- Inherit from platform base + `KseniaLaresEntity`
- Read from `coordinator.data`, never call API directly
- Use `EntityDescription` for static metadata

See `.github/instructions/blueprint.entities.instructions.md` for entity patterns.

**Repairs:**

- Create `repairs.py` in integration root (Gold Quality Scale)
- Use `async_create_issue()` with severity levels (WARNING, ERROR, CRITICAL)
- Implement `RepairsFlow` for guided user fixes
- Delete issues after successful repair

See `.github/instructions/blueprint.repairs.instructions.md` for comprehensive patterns.

**Entity availability:**

- Set `_attr_available = False` when device is unreachable
- Update availability based on coordinator success/failure
- Don't raise exceptions from `@property` methods

**State updates:**

- Use `self.async_write_ha_state()` for immediate updates
- Let coordinator handle periodic updates
- Minimize API calls (batch requests when possible)

**Setup failure handling:**

- `ConfigEntryNotReady` - Device offline/timeout, auto-retry, don't log manually (HA logs at debug)
- `ConfigEntryAuthFailed` - Expired credentials, triggers reauth flow, alternative: `entry.async_start_reauth()`

**Diagnostics:**

- **CRITICAL:** Use `async_redact_data()` from `homeassistant.helpers.redact` to remove sensitive data
- Redact: Passwords, API keys, tokens, location data, personal information

**YAML Configuration:**

⚠️ **DEPRECATED** for integrations communicating with devices/services (ADR-0010)

- New integrations MUST use config flow
- Existing YAML integrations should migrate to config flow
- Only helpers and system integrations may use YAML

## Validation Scripts

**Before committing, always run the full suite:**

```bash
script/check      # Full validation: type-check + lint-check + spell-check
```

**After editing specific file types, use the targeted script — it is faster:**

| Changed files                          | Run this                              | Why faster                                        |
| -------------------------------------- | ------------------------------------- | ------------------------------------------------- |
| `*.py` only                            | `script/python` + `script/type-check` | Fixes + reports ruff; skips yaml, shell, markdown |
| `*.yaml` / `*.yml` only                | `script/yaml-check`                   | Skips Python, Shell, Markdown, types              |
| `*.md` only                            | `script/markdown`                     | Prettier + markdownlint only                      |
| `script/` or `.devcontainer/*.sh` only | `script/shell` + `script/shell-check` | Fixes shfmt, then checks shellcheck               |
| Multiple types or unsure               | `script/lint` + `script/type-check`   | Safe default for agents                           |

**Recommended agent workflow — fix scripts already show what they couldn't fix:**

Fix-mode scripts auto-heal files **and** print remaining unfixable errors in their output.
No separate check-run is needed after a fix-mode script — its exit code and output tell you
what still needs manual attention.

```bash
# Run this loop until both commands exit 0:
script/lint         # Fixes Python + shell + markdown formatting; checks yaml + shellcheck; shows all remaining
script/type-check   # Pyright type errors — no auto-fix ever, always a manual loop
# Then fix remaining issues from the output above and repeat.
```

> **Note:** `script/lint-check`, `script/python-check`, and `script/check` are **check-only**
> (read-only, no file writes). Use them in CI/CD pipelines where side effects are not desirable.
> AI agents should always use the fix-mode scripts to benefit from auto-healing.

**Fix / format scripts (apply changes automatically):**

```bash
script/lint         # Format + fix all types (Python, Shell, Markdown)
script/python       # Ruff format + ruff check --fix  (Python only)
script/shell        # shfmt -w                        (Shell only)
script/spell        # codespell --write-changes        (spelling)
script/markdown     # Prettier --write + markdownlint  (Markdown only)
```

**Check-only scripts (never modify files):**

```bash
script/lint-check   # Check all types without changes
script/python-check # Ruff format --check + ruff check  (Python only)
script/yaml-check   # yamllint                           (YAML only)
script/shell-check  # shfmt -d + shellcheck              (Shell only)
script/markdown-check # Prettier --check + markdownlint  (Markdown only)
script/type-check   # Pyright                            (types only)
script/spell-check  # codespell                          (spelling only)
script/test         # pytest                             (tests only)
```

**Configured tools:**

| Tool                  | Scope                        | Fixes?               |
| --------------------- | ---------------------------- | -------------------- |
| **Ruff**              | Python lint + format         | ✅ `script/python`   |
| **Pyright**           | Python type checking         | ❌ manual            |
| **yamllint**          | YAML structure + style       | ❌ manual            |
| **shfmt**             | Shell script formatting      | ✅ `script/shell`    |
| **shellcheck**        | Shell script static analysis | ❌ manual            |
| **Prettier**          | Markdown formatting          | ✅ `script/markdown` |
| **markdownlint-cli2** | Markdown structure + style   | ✅ `script/markdown` |
| **codespell**         | Spelling in code + docs      | ✅ `script/spell`    |
| **pytest**            | Unit + integration tests     | ❌ n/a               |

References: [Ruff rules](https://docs.astral.sh/ruff/rules/) · [Pyright docs](https://microsoft.github.io/pyright/)

**Generate code that passes these checks on first run.** As an AI agent, you should produce higher quality code than manual development:

- Type hints are trivial for you to generate
- Async patterns are well-known to you
- Import management is automatic for you
- Naming conventions can be applied consistently

Aim for zero validation errors in generated code. The developer expects production-ready output.

See `.github/instructions/blueprint.python.instructions.md` for linter overrides and error recovery strategies.

- You may use `# noqa: CODE` or `# type: ignore` when genuinely necessary
- Use sparingly and only with good reason (e.g., false positives, external library issues)

### Error Recovery Strategy

**When validation fails, run `script/lint` first** — it auto-fixes Python and shell formatting,
and its output already shows everything it could not fix automatically (yamllint, shellcheck,
unfixable ruff errors). No separate check-run is needed on top.

For Pyright type errors run `script/type-check` — there is no auto-fix for type errors ever.

After auto-fixes are applied, only manually edit files for errors that **remain in the output**.

**Iteration strategy for remaining errors:**

1. **First attempt** — Fix the specific error reported by the tool
2. **Second attempt** — If it fails again, reconsider your approach (maybe your understanding was wrong)
3. **Third attempt** — If still failing, ask for clarification rather than looping indefinitely
4. **After 3 failed attempts** — Stop and explain what you tried and why it's not working

**When tool operations fail:**

- **File read/write errors** - Verify path exists, check for typos, try once more
- **Terminal timeouts** - Don't retry automatically; inform the user and suggest manual intervention
- **API/network timeouts in tests** - Mention in response, don't silently ignore
- **Git operations fail** - Report the error immediately; don't attempt to work around it

**When gathering context:**

- Start with semantic_search (1-2 queries maximum)
- Read 3-5 most relevant files based on search results
- If still unclear, read 2-3 more specific files
- **After ~10 file reads, you should have enough context** - make a decision or ask for clarification
- Don't fall into infinite research loops

**Context gathering strategy:**

1. **First pass** - semantic_search to find relevant areas (1-2 queries)
2. **Second pass** - Read the 3-5 most relevant files identified
3. **Evaluate** - Do you have enough context to proceed? If yes, start implementation
4. **Third pass (if needed)** - Read 2-3 additional specific files for missing details
5. **Decision point** - After ~10 file reads total, you must either:
   - Proceed with implementation based on available context
   - Ask the developer specific questions about what's unclear
   - Never continue searching indefinitely without making progress

**Commands you run yourself never wait for an answer** — nobody is there to give it, and the session hangs:

- Pass the flag that skips the question: `--yes`, `--force`, `-y`. The scripts here that ask for confirmation take
  one and stop without a terminal instead of waiting.
- `git commit -m` or `-F`, never an editor; `sudo -n`, never a password prompt.
- Start `script/develop` in the background — it runs until stopped.
- Your shell reads the developer's profile, so a core command may be an alias: `cp` can be `cp -i`, `cat` can be
  `bat`. Write `command cp`, `command mv`, `command rm` and `command` before any command whose output you parse.
  Scripts run as files are unaffected, so they need no such prefix.

## Outside the dev container

The dev container is one way in, not a requirement. Every agent runs `.agents/hooks/session-start.sh` when a session
starts — Claude Code and Copilot through `.claude/settings.json`, Codex through `.codex/hooks.json`, OpenCode through
its plugin:

- **In a Claude Code cloud session** it installs mise and runs `script/setup/bootstrap` in the background. Before
  `script/test`, `script/lint`, `script/type-check` or `script/develop`, wait until `.local/bootstrap.status` reads
  `done`; `.local/bootstrap.log` has the progress and, on `failed`, the reason.
- **On someone's own machine** it installs the pinned tools when mise is present and only reports a checkout that still
  needs `script/setup/bootstrap`. Run that yourself when the report comes — never install mise there unasked.
- **A cloud environment that asks for an install script** — Codex cloud writes one from this repository — uses
  `script/setup/toolchain --install-mise && script/setup/bootstrap`. Nothing else needs configuring.

## Testing

**Test structure:**

- `tests/` mirrors `custom_components/ksenia/` structure
- Use fixtures for common setup (Home Assistant mock, coordinator, etc.)
- Mock external API calls

**Running tests:**

```bash
script/test                           # All tests
script/test --cov-html                # With coverage report
script/test --snapshot-update         # Update Syrupy snapshots
```

See `.github/instructions/blueprint.tests.instructions.md` for comprehensive testing patterns.

## Breaking Changes

**Always warn the developer before making changes that:**

- Change entity IDs or unique IDs (users' automations will break)
- Modify config entry data structure (existing installations will fail)
- Change state values or attributes format (dashboards and automations affected)
- Alter service call signatures (user scripts will break)
- Remove or rename config options (users must reconfigure)

**Never do without explicit approval:**

- Removing config options (even if "unused")
- Changing service parameters or return values
- Modifying how data is stored in config entries
- Renaming entities or changing their device classes
- Changing unique_id generation logic

**How to warn:**

> "⚠️ This change will modify the entity ID format from `sensor.device_name` to `sensor.device_name_sensor`. Existing users' automations and dashboards will break. Should I proceed, or would you prefer a migration path?"

**When breaking changes are necessary:**

- Document the breaking change in commit message (`BREAKING CHANGE:` footer)
- Consider providing migration instructions
- Suggest version bump (major version change)
- Update documentation if it exists

## File Changes

**Scope Management:**

**Single logical feature or fix:**

- Implement completely even if it spans 5-8 files
- Example: New sensor needs entity class + platform init + code → implement all together
- Example: Bug fix requires changes in coordinator + entity + error handling → do all at once

**Multiple independent features:**

- Implement one at a time
- After completing each feature, suggest committing before proceeding to the next

**Large refactoring (>10 files or architectural changes):**

- Propose a plan first before starting implementation (`haci-planning`, where the plugin is on)
- Get explicit confirmation from developer

**A fixed bug stays fixed.** Name its class, look for the same mistake elsewhere — other platforms, entities, paths —
and fix those in the same change or list them; the commit body names the root cause. Where the lesson goes so the next
agent cannot repeat it: [`blueprint-lessons`](.agents/skills/blueprint-lessons/SKILL.md).

**Important: Do NOT create or modify tests unless explicitly requested.** Focus on implementing functionality. The developer decides when and if tests are needed.

**Translation strategy:**

- Use placeholders in code (e.g., `"config.step.user.title"`) - functionality works without translations
- Update `en.json` only when asked or at major feature completion
- NEVER update other language files automatically - extremely time-consuming
- Ask before updating multiple translation files
- Priority: Business logic first, translations later

See `.github/copilot-instructions.md` for detailed workflow guidance.

## Research and Validation

**When uncertain, consult official documentation:**

- **Always check current patterns** in [Home Assistant Developer Docs](https://developers.home-assistant.io/)
- **Read the blog** at [Home Assistant Developer Blog](https://developers.home-assistant.io/blog/) for recent changes and best practices
- **Search for examples** using Google: `site:developers.home-assistant.io [your topic]`
- **Verify with tools** before assuming - run `script/check` to catch issues early

**Don't rely on assumptions:**

- Home Assistant APIs and patterns evolve frequently
- What worked in older versions may be deprecated
- Use official docs and working examples over guesswork
- When in doubt, search for recent integration examples in Home Assistant Core

**Tool documentation:**

- [Ruff Rules](https://docs.astral.sh/ruff/rules/) - Understand what each rule checks
- [Pyright Configuration](https://microsoft.github.io/pyright/#/configuration) - Type checking options
- Don't hesitate to look up specific error codes when validation fails

## Tool Parallelization

**Safe to call in parallel:**

- Multiple `read_file` operations (different files or different sections of same file)
- `file_search` + `read_file` + `grep_search` (independent read-only operations)
- `semantic_search` followed by parallel `read_file` of results (but only 1 semantic_search at a time)

**Never call in parallel:**

- Multiple `run_in_terminal` commands (execute sequentially, wait for output)
- Multiple `replace_string_in_file` on the same file (use `multi_replace_string_in_file` instead)
- `semantic_search` with other `semantic_search` (execute one at a time)

**Best practices:**

- Batch independent read operations together in one parallel call
- After gathering context in parallel, provide brief progress update before proceeding
- For file edits, use `multi_replace_string_in_file` when making multiple changes
- Terminal commands must always be sequential to see output before next command

## Token Economy & Antigravity Hooks

- **Concise output & minimal diffs:** Keep replies tight and edits scoped to the task; never touch `manifest.json` version (managed by release-please), `.env*`, or `config/.storage/` unless explicitly asked.
- **Targeted reads:** Do not read files over 300 lines in full (e.g., `custom_components/ksenia/frontend/ksenia-security-card.js`, `AGENTS.md`) — search or read specific line ranges.
- **Ignore noise:** Dependencies, caches, logs, local DBs, lockfiles, and binary assets are excluded in `.antigravityignore`.
- **Source-of-truth files:** `custom_components/ksenia/manifest.json` (metadata/runtime deps), `custom_components/ksenia/const.py`, `custom_components/ksenia/data.py`, `pyproject.toml` (Ruff/Pyright/pytest config).
- **Automated backend Stop hook:** `.agents/hooks.json` runs `.agents/scripts/quality_check.sh` on Stop whenever backend Python files change (`./script/python-check && ./script/type-check && ./script/test`). During iteration, run targeted checks only; avoid re-running the full suite manually at the end of a task. To reproduce a failure, run the failing script directly.
- **Frontend:** `custom_components/ksenia/frontend/ksenia-security-card.js` is a standalone ES module served directly by Home Assistant — no bundler or frontend build step exists.
- **Test isolation:** Tests live in `tests/` and use `pytest` / `pytest-homeassistant` fixtures (no external DB or Docker stack).

## Additional Resources

- [Home Assistant Developer Docs](https://developers.home-assistant.io/) - Primary reference
- [Probatio LLM Documentation](https://probatio.frenck.dev/llms.txt) - Official schema validation library (replaced Voluptuous in HA 2026.9+)
- [Integration Quality Scale](https://developers.home-assistant.io/docs/integration_quality_scale_index)
- [Architecture Docs](https://developers.home-assistant.io/docs/architecture_index)
- [Ruff Rules](https://docs.astral.sh/ruff/rules/) - Linter documentation
- [Pyright Configuration](https://microsoft.github.io/pyright/#/configuration) - Type checker documentation
- [pytest Documentation](https://docs.pytest.org/) - Testing framework
- See `CONTRIBUTING.md` for contribution guidelines
