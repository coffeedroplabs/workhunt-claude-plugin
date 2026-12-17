# Changelog

All notable changes to the WorkHunt plugin for Claude are recorded here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the plugin uses [semantic versioning](https://semver.org/).

## [1.3.2] - 2026-12-16

### Fixed

- Getting set up or asking for an opinion on a job no longer starts an AI tailoring session. Direct tailoring requests still continue without a second confirmation.
- Opening existing interview prep shows saved sections without generating missing sections. Generating missing prep is a separate, explicit request for the same role.
- Setup keeps explicitly pasted resume text and sends PDF or Word uploads to WorkHunt Builder, rather than reading or transcribing Claude attachments.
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

- `tailor` passes a job posting link to WorkHunt as `jobUrl`, and WorkHunt reads the page, instead of Claude fetching it with its web fetch tool. When a site blocks that (LinkedIn, SEEK), it asks for the posting text; the blocked attempt spends nothing.
- `prep` names the one or two questions to focus on, instead of listing them, where the client shows WorkHunt's interview prep card.
- The "connect WorkHunt" fallback, the homepage and the documentation link point to the setup guide at https://workhunt.ai/claude/.
- The daily allowance is called "AI tailoring sessions", as in the WorkHunt app.
- The eval mocks hold the connector's current 15 tools, with two new cases for job links.

## [1.1.0] - 2026-11-13

### Added

- The saved stage: `track` saves a job to apply to later, `pipeline` lists saved jobs first, and `tailor` moves a saved job to tailored.

## [1.0.0] - 2026-11-11

### Added

- Skills: `tailor` (tailor a resume to a job posting, then offer a cover letter and tracking), `pipeline` (review the application pipeline and suggest moves), `prep` (interview prep and a mock interview) and `track` (log application updates from a plain-language message).
- The WorkHunt connector, a remote MCP server at `https://api.workhunt.ai/mcp`, with OAuth sign-in.
- An eval suite with mocked tools, so the skills can be tested without a WorkHunt account.
