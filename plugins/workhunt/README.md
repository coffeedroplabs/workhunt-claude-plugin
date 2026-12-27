# workhunt for Claude

Search curated job listings, tailor your resume to a job posting, write a matching cover letter, prepare for an interview for a tailored role, and review or update your workhunt pipeline in Claude. The plugin bundles the workhunt connector, a remote MCP server at https://api.workhunt.ai/mcp, with six guided skills: getting you set up, searching jobs, tailoring to a posting, reviewing your pipeline, preparing for interviews and logging what happened.

## What you need

- A workhunt account, free to start at https://workhunt.ai. Tailoring starts from your baseline resume: say "Use workhunt to get me set up" and explicitly paste your own resume text, or upload the file directly in workhunt Builder at https://app.workhunt.ai/builder.
- Full interview prep requires eligible workhunt access. On the free plan, a new preview may use a daily slot. It contains three questions and a link to a voice mock interview, not full prep. AI tailoring uses your plan's daily allowance.
- Claude Code, Claude Cowork, or a claude.ai account where plugins and connectors are available.

## Install

Open Plugins in Claude, or Customize then Plugins in workspaces with the older navigation. Use the repository README to add the workhunt marketplace or upload the release ZIP. Public directory availability is separate; if the workhunt listing is available for your account, you can add it there. After installing, open the workhunt connector and sign in. You sign in and approve on workhunt's own page; Claude never sees your password.

If you already added the workhunt connector directly, you do not need to connect twice. To revoke access, disconnect workhunt separately in Claude. Removing the plugin alone does not disconnect the connector.

## Skills

Each skill is a short set of instructions that tells Claude which workhunt tools to call, in what order, and what to do with the result.

| Skill | Command | What it does | Try saying |
| --- | --- | --- | --- |
| start | `/workhunt:start` | Checks your account, saves your resume as your baseline if you have none, then asks whether to search jobs or tailor to a posting. | "Use workhunt to get me set up" |
| jobs | `/workhunt:jobs` | Searches workhunt's curated job catalogue by role, location, work mode or salary, with one-step handoff to tailor or save a role. | "Find hybrid senior backend engineer jobs in Sydney" |
| tailor | `/workhunt:tailor` | Tailors your baseline resume to a posting (pasted text, or a link workhunt reads for you), then offers a cover letter and tracking. | "Tailor my resume to this job: [paste the posting]" |
| pipeline | `/workhunt:pipeline` | Reviews your applications by stage, flags upcoming and overdue next steps and applications that have gone quiet, and suggests moves. Changes nothing until you confirm. | "How's my job hunt going?" |
| prep | `/workhunt:prep` | Opens saved interview prep for the matching tailored session, generates missing sections on request and can run a short mock interview. | "Prep me for my Northwind interview" |
| track | `/workhunt:track` | Logs a new application, a status change, an interview date or a note from a plain-language message. | "Applied to Contoso for Software Engineer today, phone screen next Tuesday" |

You can ask in plain language on every supported surface. The slash commands are shortcuts in Claude Code.

## A first run

1. You say "Use workhunt to get me set up". Claude checks your account and, if workhunt has no resume for you yet, asks you to paste your own text to save it as the baseline or points you to workhunt Builder for a file upload.
2. You paste a posting and ask for a tailored resume. Claude tailors it in workhunt and gives you a link to review every change. If it is still being written, open that same link to check progress.
3. You ask for a cover letter. Claude generates it, shows the body and links to it in workhunt.
4. You say you applied today. Claude checks the tracker and records the existing or new application as applied. That stage records what happened, not a submitted file.
5. A week later you ask how the job hunt is going. Claude runs the pipeline review and suggests the follow-ups worth doing this week.

## Tools

The connector gives Claude these tools:

- `search_jobs`
- `list_resumes`, `get_resume`, `create_baseline_resume`
- `tailor_resume` (takes the posting text or a link), `list_tailoring_sessions`
- `generate_cover_letter`, `get_cover_letter`
- `generate_interview_prep`, `get_interview_prep`
- `list_applications`, `get_application`, `add_application`, `update_application_status`, `add_application_note`
- `get_account_status`, `get_operation_status`

Nothing can be deleted through Claude; deleting and editing resume content happen in the workhunt app. New tailoring uses one daily AI tailoring session. If workhunt returns an existing result, it is not a new draft. Reading saved prep starts no generation. Creating prep requires a separate request and depends on what workhunt reports for your account; a limited preview does not include the full sections. Claude asks before starting work unless you asked for it directly.

## Troubleshooting

- No workhunt tools available: run `/mcp` in Claude Code and sign in to workhunt, or follow the setup guide at https://workhunt.ai/claude/.
- A job link will not load: some sites (LinkedIn and SEEK among them) block other apps from reading their pages. If workhunt confirms it could not import the page and no session was used, paste the posting text instead. If the outcome is unclear, check your saved sessions before trying again.
- "Set a baseline resume first": open https://app.workhunt.ai/builder, upload or build a resume and mark it as baseline.
- Hitting a daily limit: The web app and Claude share one allowance. Ask for your balance and reset time.
- Limited prep: full prep depends on eligibility. A preview is not a complete interview pack.
- Commands not showing: restart Claude Code after installing, then run `/plugin` to confirm the plugin is enabled.

## What the plugin sends and where

The plugin is six instruction files (skills) and one connector entry. It runs no code on your machine: there are no hooks, no commands and no telemetry, and it stores no credentials.

- To workhunt (`https://api.workhunt.ai/mcp`), only when Claude calls a tool: the resume text you explicitly provide for a baseline, the job posting text or link you ask it to tailor to, and the application details you ask it to log (company, role, status, dates, notes). workhunt returns your resumes, cover letters, interview prep and applications to Claude so it can answer you. workhunt stores what those requests create in your account. Its privacy policy describes how it handles data, including AI processing and retention.
- Sign-in is OAuth on workhunt's own page. Claude holds an access token for your account; the plugin never sees your password.
- If you give the tailor skill a job posting link, Claude passes it to workhunt, which reads the page from its own servers and keeps the link with the posting. The plugin contacts no other host.

## Privacy and support

- Privacy policy: https://workhunt.ai/privacy/ (see Browser extension and connected AI assistants, Personal data retention, and International transfers).
- Terms: https://workhunt.ai/terms/
- Support: https://workhunt.ai/contact/ or support@workhunt.ai
- Setup guide: https://workhunt.ai/claude/

## License

MIT, see LICENSE.

