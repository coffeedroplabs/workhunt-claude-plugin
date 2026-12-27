---
name: start
description: "Gets the user set up with workhunt and on to their first tailored resume: checks their account, saves their resume as the baseline if they have none, then asks for a job to tailor to. Use when the user says to set up or get started with workhunt, asks what workhunt can do or how to use it, or has just connected workhunt. Do not use when they already shared a job posting to tailor to; that is the tailor workflow."
---

# Get started with workhunt

Take the user from "just connected" to their first tailored resume in as few messages as you can. Ask one thing at a time and keep each message short.

## Workflow

1. Call get_account_status. It reads the account and spends nothing.

2. Say in one or two sentences what workhunt does: it searches curated job listings (`search_jobs` / the jobs workflow), tailors their own resume to a job posting, writes a matching cover letter, prepares them for interviews and tracks their applications. Do not give a longer tour.

3. **No baseline resume** (`hasBaselineResume` is false). Every tailored resume starts from the user's baseline resume, so get that first:

   - Ask them to paste their own resume text here to save as their baseline, or open workhunt Builder to upload a PDF or Word file. Say that workhunt keeps the baseline and only rearranges and rewords what is already in it.
   - When they explicitly provide their own resume as plain text for this setup, call get_operation_status() with no arguments to mint a fresh UUIDv7 requestId, then pass that text unchanged as resumeText with requestId to create_baseline_resume once. If the outcome is uncertain, check get_operation_status(requestId) before retrying. Never read or transcribe an attachment for this call, pull resume content from other chats or memory, or write, improve, summarise or complete a baseline yourself.
   - If they have a file, give them the workhunt Builder link https://app.workhunt.ai/builder, or invite them to paste their own resume text directly. Do not call create_baseline_resume from an attachment, forward an attachment URL or ID, or fill resumeFile. Check get_account_status again only when they say the baseline is saved in workhunt.
   - After saving, share the returned editUrl if present and continue to step 4. Never construct a link from a guess.

4. **Baseline resume in place.** Tell them how many AI tailoring sessions they have left today (`tailoringsLeftToday` of `dailyLimit`) and ask whether they want to search for jobs (the jobs workflow with `search_jobs`) or share a job posting they already have (text or link) to tailor to.

   - If `canTailor` is false, say when the allowance resets, using `resetsAt` and stated in how many hours rather than as a bare timestamp. Offer what needs no session meanwhile: searching jobs with `search_jobs`, logging applications they have already sent (the track workflow), or saving jobs to apply to later.

5. When they share a posting, follow the tailor workflow, including its spend decision. If they clearly asked to tailor their resume to that posting, continue without asking again, unless canTailor is false. Getting set up, completing the baseline, sharing a posting by itself, asking for an opinion, or a tool suggestion to start does not authorize tailoring. For an opinion, answer the question first; if offering to tailor, ask once and say it uses one daily AI tailoring session. Do not call tailor_resume until they agree.

6. If they mention applications they have already sent, offer to log them so the tracker is complete (the track workflow). Do not log anything they have not told you about.

## Rules

- Tools are named by their bare names (get_account_status, get_operation_status, create_baseline_resume, search_jobs, ...). Depending on the client they carry a prefix such as mcp__plugin_workhunt_workhunt__ or a connector prefix; any workhunt tool with the matching bare name is the right one. If no workhunt tools are available at all, tell the user to connect workhunt (in Claude Code, run /mcp and sign in to "workhunt"; in claude.ai, open the workhunt page under Plugins or the older Customize menu and connect workhunt) and give them the setup guide, https://workhunt.ai/claude/. Do not try to do the task another way.

- Do not ask for anything workhunt already has, such as their name, email or plan. Ask for job preferences only if they want help finding what to apply to.

- Never delete anything (there are no delete tools). Deleting and editing resume content happen in the workhunt app.

- A workhunt tool error is written for the user (for example "You already have a baseline resume", a daily limit, or a paid-plan requirement such as Starter, Pro, Turbo, or Lifetime). Relay it in plain words, include any link it contains, and do not retry the call. "You already have a baseline resume" means step 3 is done: go on to step 4.

- If the user asks about their plan or limits, answer from get_account_status.

- End with the workhunt link the last relevant tool returned (editUrl, tailorUrl, openUrl or trackerUrl) so the user can review or continue in workhunt.
