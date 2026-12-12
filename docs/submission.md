# Claude plugin directory submission

Working notes for submitting at https://claude.ai/directory/manage (Submit new > Plugin bundle). Checked boxes were verified on 2026-11-11; the rest need your accounts.

## Before submitting

- [x] No plugin file holds commands or web addresses the directory policy refuses: v1.2.0 was refused for the install commands in the plugin README and the links in the eval mocks. From 1.3.1 the evals live in `evals/` at the root and the install commands in the root README; `scripts/check-plugin.sh` guards both.

- [x] The repository is public.
- [x] `main` has the `Validate` workflow passing.
- [x] `workhunt--v<version>` is tagged and the GitHub release has `workhunt-plugin.zip`.
- [ ] The WorkHunt connector (the MCP server at `https://api.workhunt.ai/mcp`) is submitted or listed as a connector.
- [ ] Tool descriptions on the server contain no instructions aimed at Claude. `tailor_resume` and `get_resume` used to; the fix is on `resumae-api` `main` and was deployed to production (Fly v488) on 2026-11-11. Tick this once a signed-in `tools/list` shows the new wording. The skills carry the guidance instead.
- [ ] `evals/mocks/workhunt/_tools.json` matches the live connector's tools (names, descriptions and input fields). It holds the corrected `tailor_resume` and `get_resume` descriptions, so tick it together with the item above.
- [ ] A reviewer test account exists (see below).
- [x] Privacy, terms, contact and setup URLs in `plugins/workhunt/.claude-plugin/plugin.json` load without signing in.
- [x] The MCP endpoint answers unauthenticated requests with 401 and OAuth metadata (PKCE S256, dynamic client registration, refresh tokens).
- [ ] The release zip uploads cleanly in claude.ai and Claude Cowork. If the upload rejects the `argument-hint` key in `plugins/workhunt/skills/{tailor,prep,track}/SKILL.md`, remove it; `$ARGUMENTS` works without it.

## Source

- Repository: `coffeedroplabs/workhunt-claude-plugin`
- Plugin path: `plugins/workhunt`. The directory then scans only that folder; submitted from the repository root it also scans `scripts/` and `.github/`, and holds the plugin for a reviewer.
- Track: `main`, publishing each version manually until a few releases have gone through.

## Listing details

- Name: WorkHunt
- Short description: Tailor resumes to job postings and track your job applications with WorkHunt.
- Long description: Tailor your resume to any job posting, write a matching cover letter and interview prep, and track every application through your pipeline, without leaving Claude. Five skills get you set up and cover the parts of a job search you repeat: tailoring to a posting, reviewing your pipeline, preparing for interviews and logging what happened.
- Category: Productivity
- Example prompts:
  - "Use WorkHunt to get me set up"
  - "Tailor my resume to this job: [paste the posting]"
  - "How's my job hunt going?"
  - "Prep me for my Northwind interview"
  - "Applied to Contoso for Software Engineer today, phone screen next Tuesday"
- Icon: `plugins/workhunt/assets/icon.png` (512 x 512)
- Documentation: https://workhunt.ai/claude/
- Support: https://workhunt.ai/contact/ and support@workhunt.ai
- Privacy policy: https://workhunt.ai/privacy/
- Terms: https://workhunt.ai/terms/

## Data handling

- What leaves Claude: the job posting text or link the user asks to tailor to, and the application details the user asks to log (company, role, status, dates, notes). Sent only to `https://api.workhunt.ai/mcp`, only when Claude calls a tool.
- What comes back: the user's own resumes, cover letters, interview prep and applications.
- Authentication: OAuth on WorkHunt's sign-in page. The plugin holds no credentials and has no `userConfig`.
- Local execution: none. No hooks, commands, agents or bundled binaries.
- Other network access: none by the plugin or by Claude. A job posting link the user supplies goes to WorkHunt's `tailor_resume` tool, which reads the page on WorkHunt's servers.
- Storage: Sydney, Australia (database, file storage and API hosting). WorkHunt stores what Claude's requests create (tailored resumes, cover letters, interview prep, applications) in the user's account.
- AI processing on WorkHunt's side: tailored resumes are written by Anthropic (Claude), which deletes the content within 30 days and does not train on it; cover letters, interview prep and job analysis go through OpenRouter (currently Google), with data collection disabled, as does the tailored resume when Claude is unavailable.
- Retention: data is kept while the account is open. Deleting the account from Settings takes effect immediately; only billing records and audit entries required by law are kept.
- Connection: access tokens last an hour and renew for up to 30 days of inactivity, at most 90 days after approval. Users disconnect from Claude's connector settings.
- Model training and sale: resume and job-search content is not used to train AI models, and personal information is not sold.

These statements were checked against https://workhunt.ai/privacy/ (last updated 8 November 2026) on 2026-11-11.

## Compliance

- Licence: MIT (`LICENSE`).
- Destructive actions: none. No tool deletes anything; every tool declares `destructiveHint: false`.
- Paid usage: tailoring spends one of the user's daily AI tailoring sessions, and interview prep needs a WorkHunt pass. The skills ask before tailoring unless the user asked for it directly.

## Reviewer test account

Provide through the form, never in this repository:

- An account with a baseline resume, at least five applications across stages (one with a tailored session), an active WorkHunt pass and enough daily allowance for several tailoring runs.
- Steps: install the plugin, sign in to the WorkHunt connector, then try the five example prompts above.

## After listing

- Replace the README line "The plugin will also be in the Claude plugin directory once it is listed there." with the directory install step.
- Ask about a listing in `anthropics/claude-plugins-official` through that repository's submission form or an Anthropic contact.
