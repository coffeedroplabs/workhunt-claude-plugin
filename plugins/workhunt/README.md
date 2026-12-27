# workhunt for Claude

Search curated jobs, tailor your saved WorkHunt resume to a posting, request a matching cover letter, prepare for an interview and track applications in Claude. The plugin bundles six guided skills and the WorkHunt Claude connector at `https://api.workhunt.ai/mcp/claude`.

## What you need

- A workhunt account, free to start at https://workhunt.ai.
- For tailoring or sorting jobs by fit, save your resume in [WorkHunt Builder](https://app.workhunt.ai/builder) and mark it as your baseline. You can upload a file or build a resume there. Claude uses only resumes saved in WorkHunt. Keep resume text, files and file links out of chat.
- Full interview prep requires eligible workhunt access. On the free plan, a new preview may use a daily slot. It contains three questions and a link to a voice mock interview, not full prep. AI tailoring uses your plan's daily allowance.
- Claude Code, Claude Cowork, or a claude.ai account where plugins and connectors are available.

## Install

Open Plugins in Claude, or Customize then Plugins in workspaces with the older navigation. Use the repository README to add the workhunt marketplace or upload the release ZIP. Public directory availability is separate; if the workhunt listing is available for your account, you can add it there. After installing, open the workhunt connector and sign in. You sign in and approve on workhunt's own page; Claude never sees your password.

If your existing connection already uses `https://api.workhunt.ai/mcp/claude`, keep it. If it uses the older endpoint, connect and approve the new Claude URL separately. Approving the new URL does not revoke the old connection. Disconnect it separately in Claude. Removing the plugin alone does not revoke connector access.

## Skills

Each skill is a short set of instructions that tells Claude which workhunt tools to call, in what order, and what to do with the result.

| Skill | Command | What it does | Try saying |
| --- | --- | --- | --- |
| start | `/workhunt:start` | Checks your account and daily allowance. If you need a baseline, it links to WorkHunt Builder. Otherwise it offers job search or tailoring. | "Use workhunt to get me set up" |
| jobs | `/workhunt:jobs` | Searches workhunt's curated job catalogue by role, location, work mode or salary, with one-step handoff to tailor or save a role. | "Find hybrid senior backend engineer jobs in Sydney" |
| tailor | `/workhunt:tailor` | Tailors your saved baseline to job posting text or a public job link, then offers a cover letter and tracking. | "Tailor my saved resume to the job posting below." |
| pipeline | `/workhunt:pipeline` | Reviews your applications by stage, flags upcoming and overdue next steps and applications that have gone quiet, and suggests moves. Changes nothing until you confirm. | "How's my job hunt going?" |
| prep | `/workhunt:prep` | Opens saved interview prep for the matching tailored session, generates missing sections on request and can run a short mock interview. | "Prep me for my Northwind interview" |
| track | `/workhunt:track` | Logs a new application, a status change, an interview date or a note from a plain-language message. | "Applied to Contoso for Software Engineer today, phone screen next Tuesday" |

You can ask in plain language on every supported surface. The slash commands are shortcuts in Claude Code.

## A first run

1. Say "Use workhunt to get me set up". Claude checks your account. If you need a baseline, save one in [WorkHunt Builder](https://app.workhunt.ai/builder) and tell Claude when it is saved. Claude checks again without spending a session.
2. Share the job posting text or its public URL and ask Claude to tailor your saved resume. Sharing the posting alone does not start a tailoring session. Claude gives you a link to review the tailored copy and check its progress.
3. You ask for a cover letter. Claude generates it, shows the body and links to it in workhunt.
4. You say you applied today. Claude checks the tracker and records the existing or new application as applied. That stage records what happened, not a submitted file.
5. A week later you ask how the job hunt is going. Claude runs the pipeline review and suggests the follow-ups worth doing this week.

## Tools

The connector provides 16 tools.

- `search_jobs`
- `list_resumes`, `get_resume`
- `tailor_resume` (takes the posting text or a link), `list_tailoring_sessions`
- `generate_cover_letter`, `get_cover_letter`
- `generate_interview_prep`, `get_interview_prep`
- `list_applications`, `get_application`, `add_application`, `update_application_status`, `add_application_note`
- `get_account_status`, `get_operation_status`

Nothing can be deleted through Claude; deleting and editing resume content happen in the workhunt app. New tailoring uses one daily AI tailoring session. If workhunt returns an existing result, it is not a new draft. Reading saved prep starts no generation. Creating prep requires a separate request and depends on what workhunt reports for your account; a limited preview does not include the full sections. Claude asks before starting work unless you asked for it directly.

## Troubleshooting

- No workhunt tools available: run `/mcp` in Claude Code and sign in to workhunt, or follow the setup guide at https://workhunt.ai/claude/.
- A job link will not load: some sites (LinkedIn and SEEK among them) block other apps from reading their pages. If workhunt confirms it could not import the page and no session was used, paste the posting text instead. If the outcome is unclear, check your saved sessions before trying again.
- If your baseline is missing, save your resume as the baseline in [WorkHunt Builder](https://app.workhunt.ai/builder). You can still search by relevance or newest without one.
- Hitting a daily limit: The web app and Claude share one allowance. Ask for your balance and reset time.
- Limited prep: full prep depends on eligibility. A preview is not a complete interview pack.
- Commands not showing: restart Claude Code after installing, then run `/plugin` to confirm the plugin is enabled.

## What the plugin sends and where

The plugin is six instruction files (skills) and one connector entry. It runs no code on your machine: there are no hooks, no commands and no telemetry, and it stores no credentials.

- When Claude calls a tool at `https://api.workhunt.ai/mcp/claude`, it can send search filters, job posting text or a public job URL, job details, record and request IDs, and application details you ask it to log (company, role, status, dates and notes). The connector has no input for resume text or files from chat.
- WorkHunt uses the baseline in your account and keeps the original when it creates a tailored copy. It can return saved resumes, cover letters, interview prep and applications to Claude. WorkHunt stores the results of requested changes in your account. Its privacy policy describes AI processing and retention.
- Sign-in is OAuth on workhunt's own page. Claude holds an access token for your account; the plugin never sees your password.
- If you give the tailor skill a job posting link, Claude passes it to workhunt, which reads the page from its own servers and keeps the link with the posting. The plugin contacts no other host.

## Privacy and support

- Privacy policy: https://workhunt.ai/privacy/ (see Browser extension and connected AI assistants, Personal data retention, and International transfers).
- Terms: https://workhunt.ai/terms/
- Support: https://workhunt.ai/contact/ or support@workhunt.ai
- Setup guide: https://workhunt.ai/claude/

## License

MIT, see LICENSE.
