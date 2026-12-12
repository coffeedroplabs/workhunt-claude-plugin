---
name: start
description: "Gets the user set up with WorkHunt and on to their first tailored resume: checks their account, saves their resume as the baseline if they have none, then asks for a job to tailor to. Use when the user says to set up or get started with WorkHunt, asks what WorkHunt can do or how to use it, or has just connected WorkHunt. Do not use when they already shared a job posting to tailor to; that is the tailor workflow."
---

# Get started with WorkHunt

Take the user from "just connected" to their first tailored resume in as few messages as you can. Ask one thing at a time and keep each message short.

## Workflow

1. Call get_account_status. It reads the account and spends nothing.

2. Say in one or two sentences what WorkHunt does: it tailors their own resume to a job posting, writes a matching cover letter, prepares them for interviews and tracks their applications. Do not give a longer tour.

3. **No baseline resume** (`hasBaselineResume` is false). Every tailored resume starts from the user's baseline resume, so get that first:

   - Ask them to paste their resume, or attach it as a PDF or Word file. Say that WorkHunt keeps it as their baseline and only rearranges and rewords what is already in it.
   - When they share it, call create_baseline_resume once with the full resume text, unchanged. For an attached file, pass the file's full text. Never write, improve, summarise or complete a resume for them to use as the baseline. If you cannot read the file, ask them to paste the text instead.
   - If they would rather upload it in WorkHunt, give them https://app.workhunt.ai/builder and ask them to tell you when it is saved, then call get_account_status again.
   - After it is saved, give the `editUrl` so they can check how WorkHunt read it, then go on to step 4.

4. **Baseline resume in place.** Tell them how many AI tailoring sessions they have left today (`tailoringsLeftToday` of `dailyLimit`) and ask for a job they want to apply to: the posting text, or a link to it.

   - If `canTailor` is false, say when the allowance resets, using `resetsAt` and stated in how many hours rather than as a bare timestamp. Offer what needs no session meanwhile: logging applications they have already sent (the track workflow) or saving jobs to apply to later.

5. When they share a posting, follow the tailor workflow from its first step. They asked to get started, so they want it tailored: do not ask again before tailoring.

6. If they mention applications they have already sent, offer to log them so the tracker is complete (the track workflow). Do not log anything they have not told you about.

## Rules

- Tools are named by their bare names (get_account_status, create_baseline_resume, ...). Depending on the client they carry a prefix such as mcp__plugin_workhunt_workhunt__ or a connector prefix; any WorkHunt tool with the matching bare name is the right one. If no WorkHunt tools are available at all, tell the user to connect WorkHunt (in Claude Code, run /mcp and sign in to "workhunt"; in claude.ai, open the plugin's page under Customize and connect WorkHunt) and give them the setup guide, https://workhunt.ai/claude/. Do not try to do the task another way.

- Do not ask for anything WorkHunt already has, such as their name, email or plan. Ask for job preferences only if they want help finding what to apply to.

- Never delete anything (there are no delete tools). Deleting and editing resume content happen in the WorkHunt app.

- A WorkHunt tool error is written for the user (for example "You already have a baseline resume", a daily limit, "needs a WorkHunt pass"). Relay it in plain words, include any link it contains, and do not retry the call. "You already have a baseline resume" means step 3 is done: go on to step 4.

- If the user asks about their plan or limits, answer from get_account_status.

- End with the WorkHunt link the last relevant tool returned (editUrl, tailorUrl, openUrl or trackerUrl) so the user can review or continue in WorkHunt.
