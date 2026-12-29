# Changelog

All notable changes to the workhunt plugin for Claude are recorded here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the plugin uses [semantic versioning](https://semver.org/).

## [1.4.2] - 2026-12-29

### Fixed

- Prep and Pipeline use only the WorkHunt Claude connector, like the other skills, so an older connection to another account is never read or changed.

## [1.4.1] - 2026-12-27

### Fixed

- Restricted Track to the connected WorkHunt tools. If the connector is unavailable, Track directs users to WorkHunt OAuth and stops.
- Removed the optional `network.hosts` manifest entry. The plugin still uses `/mcp/claude` and tailors resumes saved in WorkHunt.

## [1.4.0] - 2026-12-27

### Added

- `jobs` skill: searches workhunt's curated job catalogue via `search_jobs` with normalized market, location, work mode, salary currency and sort filters (including `distance` and `fit`), handling free-plan caps and missing baseline errors, with one-step handoff to `tailor_resume` or `add_application`.
- `evals/jobs-search/` eval case and updated 17-tool eval fixtures synced 1:1 with the live workhunt MCP server.
- Declared `network.hosts` (`api.workhunt.ai`) in `plugin.json`.

### Changed

- Updated `tailor`, `pipeline`, `prep`, `start` and `track` skills to mint UUIDv7 `requestId` values via `get_operation_status()` before generation calls, require `get_application` with `expectedStatus` and `expectedUpdatedAt` before `update_application_status`, pass `jobDescriptionId`, `postingUrl` and `nextTime`, and use current paid-plan wording (`Starter, Pro, Turbo, or Lifetime`).
- Updated plugin README to list all 6 skills and all 17 MCP tools.
- Bumped `CLAUDE_CODE_VERSION` in CI workflows to `2.1.348`.

## [1.3.2] - 2026-12-16

### Fixed

- Getting set up or asking for an opinion on a job no longer starts an AI tailoring session. Direct tailoring requests still continue without a second confirmation.
- Opening existing interview prep shows saved sections without generating missing sections. Generating missing prep is a separate, explicit request for the same role.
- Setup keeps explicitly pasted resume text and sends PDF or Word uploads to workhunt Builder, rather than reading or transcribing Claude attachments.
- Lookups and uncertain outcomes no longer prompt a second tailoring call. An application stage is not evidence that a specific file was sent.
- Updated guidance for the new Plugins page, marketplace installs, manual ZIP updates and Anthropic's separate connector and bundle reviews.

## [1.3.1] - 2026-12-12

### Changed

- Directory policy: the plugin folder no longer holds files with commands or web addresses that the Claude plugin directory refuses. The eval cases and tool mocks moved from `plugins/workhunt/evals/` to `evals/` at the repository root (`scripts/run-evals.sh` copies them in for a run), and the install commands moved from the plugin README to the repository README.

## [1.3.0] - 2026-12-11

### Added

- `start` skill: gets a new user set up. It checks the account with `get_account_status`, saves the user's pasted or attached resume as the baseline with `create_baseline_resume` when there is none, says how many AI tailoring sessions are left today, and asks for a job to tailor to.
- Eval cases for `start`: a new user, a new user who pastes a resume, a user who already has a baseline, and a request it should not pick up.

### Changed

- The README's first run and requirements start from the `start` skill instead of asking for a baseline resume up front.
- The eval mocks hold the connector's current tools: `create_baseline_resume` also takes an attached file (`resumeFile`), `get_account_status` no longer returns pass prices, and cover letters return `notInResume`.

## [1.2.0] - 2026-11-25

### Changed

- `tailor` passes a job posting link to workhunt as `jobUrl`, and workhunt reads the page, instead of Claude fetching it with its web fetch tool. When a site blocks that (LinkedIn, SEEK), it asks for the posting text; the blocked attempt spends nothing.
- `prep` names the one or two questions to focus on, instead of listing them, where the client shows workhunt's interview prep card.
- The "connect workhunt" fallback, the homepage and the documentation link point to the setup guide at https://workhunt.ai/claude/.
- The daily allowance is called "AI tailoring sessions", as in the workhunt app.
- The eval mocks hold the connector's current 15 tools, with two new cases for job links.

## [1.1.0] - 2026-11-13

### Added

- The saved stage: `track` saves a job to apply to later, `pipeline` lists saved jobs first, and `tailor` moves a saved job to tailored.

## [1.0.0] - 2026-11-11

### Added

- Skills: `tailor` (tailor a resume to a job posting, then offer a cover letter and tracking), `pipeline` (review the application pipeline and suggest moves), `prep` (interview prep and a mock interview) and `track` (log application updates from a plain-language message).
- The workhunt connector, a remote MCP server at `https://api.workhunt.ai/mcp`, with OAuth sign-in.
- An eval suite with mocked tools, so the skills can be tested without a workhunt account.
