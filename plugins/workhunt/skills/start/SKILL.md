---
name: start
description: "Checks the user’s WorkHunt account and helps them get started. Directs them to WorkHunt Builder to save a missing baseline or offers job search and tailoring when ready. Use when the user says to set up or get started with workhunt, asks what workhunt can do or how to use it, or has just connected workhunt. Do not use when they already shared a job posting to tailor to; that is the tailor workflow."
---

# Get started with workhunt

Take the user from "just connected" to their first tailored resume in as few messages as you can. Ask one thing at a time and keep each message short.

## Workflow

1. Call get_account_status first. This check uses no tailoring session. If the check fails or hasBaselineResume is unknown, stop without assuming the user has a baseline.

2. Say in one or two sentences what workhunt does: it searches curated job listings (`search_jobs` / the jobs workflow), tailors their saved baseline resume to a job posting, writes a matching cover letter, prepares them for interviews and tracks their applications. Do not give a longer tour.

3. **No baseline resume** (`hasBaselineResume` is false). Explain that WorkHunt tailors a copy and keeps their original resume. Ask them to open [WorkHunt Builder](https://app.workhunt.ai/builder), upload or build their resume there and mark it as their baseline. Stop here. Check get_account_status again only when they say the baseline is saved. Only continue to step 4 when `hasBaselineResume` is true.

4. **Baseline resume in place.** Tell them how many AI tailoring sessions they have left today (`tailoringsLeftToday` of `dailyLimit`). If `canTailor` is true, ask whether they want to search for jobs (the jobs workflow with `search_jobs`) or share a job posting they already have (text or link) to tailor to.

   - If `canTailor` is false, say when the allowance resets, using `resetsAt` and stated in how many hours rather than as a bare timestamp. Offer what needs no session meanwhile: searching jobs with `search_jobs`, logging applications they have already sent (the track workflow), or saving jobs to apply to later.

5. When they share a posting, follow the tailor workflow, including its spend decision. If they explicitly requested tailoring for this posting and the account has a baseline and an available session, proceed without asking again. Getting set up, completing the baseline, sharing a posting by itself, asking for an opinion, or a tool suggestion to start does not authorize tailoring. Answer an opinion request first. If offering to tailor, ask once and say it uses one daily AI tailoring session. Do not call tailor_resume until they agree.

6. If they mention applications they have already sent, offer to log them so the tracker is complete (the track workflow). Do not log anything they have not told you about.

## Rules

- Never request, read, transcribe, compose or forward a resume from chat, an attachment, a file link or past conversations. Even if the user supplies one, direct them to Builder to save it themselves. Do not claim it was saved or call get_operation_status for setup.

- Tools are named by their bare names (get_account_status, search_jobs, ...). Depending on the client they carry a prefix such as mcp__plugin_workhunt_workhunt__ or a connector prefix. Use the WorkHunt Claude connector only. Never switch to an older connection to import a resume. If no workhunt tools are available at all, tell the user to connect workhunt (in Claude Code, run /mcp and sign in to "workhunt"; in claude.ai, open the workhunt page under Plugins or the older Customize menu and connect workhunt) and give them the setup guide, https://workhunt.ai/claude/. Do not try to do the task another way.

- Do not ask for anything workhunt already has, such as their name, email or plan. Ask for job preferences only if they want help finding what to apply to.

- Never delete anything (there are no delete tools). Deleting and editing resume content happen in the workhunt app.

- Explain tool errors in plain words, include any relevant WorkHunt link and stop. Do not retry or infer account status from an error.

- If the user asks about their plan or limits, answer from get_account_status.

- End with the workhunt link the last relevant tool returned (editUrl, tailorUrl, openUrl or trackerUrl) so the user can review or continue in workhunt.
