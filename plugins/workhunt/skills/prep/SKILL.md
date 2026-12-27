---
name: prep
description: "Prepares the user for a job interview with workhunt interview prep (likely questions, a company brief, recruiter-screen scripts) and can run a short mock interview. Use when the user has an interview or screen coming up for a job they are tracking or tailored for, or asks to prep, practise or rehearse for an interview."
argument-hint: "[company or role]"
---

# Prepare for an interview

Get the user ready for a specific interview using the prep workhunt already holds for their tailored session.

## Find and read the role

1. Use the exact session for the requested role if workhunt has already returned it in this request. Otherwise use list_applications, checking each page and matching the company and role in $ARGUMENTS or the user's request. Prefer a linked sessionId. If the user is looking for earlier tailored work without a linked session, check list_tailoring_sessions too.
2. Ask which job if several match. Never attach a session to a tracker entry yourself. If you cannot identify the right session, explain that workhunt prep requires a tailored session, offer to tailor first, then stop.
3. Call get_interview_prep(sessionId) before any generation, including on repeat requests. It reads saved prep without using a preview slot. A specific "no interview prep for that session" message means nothing was returned; a suggestion to generate is not permission. Stop on other errors or unknown results.
4. For a request to show, review or rehearse only, use what was returned. Say which requested sections are missing. Offer to create them if helpful but never start without the user's request.

**Preview rule for every read and generation:** If isPreview is true, label the result a preview. Show the returned questions (normally three) and the exact openUrl for the voice mock interview when supplied. Then stop. Never fill missing sections, follow pending entries or regenerate a saved preview. Do not present it as full prep.

## Create only what the user requested

Proceed only for an explicit request to generate missing prep for this role. A conditional request (show it if saved, otherwise create it) counts when the condition is met. Check get_account_status before generating. Account status is not a guarantee of the mode the server will use.

- **Limits first.** The same tool can return full prep or a preview. If the user rules out a possible outcome, such as a preview, full prep or additional questions, do not invoke the tool. Show matching saved work. Explain the limit and, if useful, ask whether either eligible mode is acceptable.
- **Full access** (interviewPrepIncluded is true). Before each generation call, call get_operation_status() with no arguments to mint a fresh UUIDv7 requestId. Call generate_interview_prep with the exact sessionId, requestId, and sections limited to the missing sections the user requested. Skip generation if none are missing. After a successful non-preview result, continue only with the authorized sections returned in pending (minting a fresh requestId before each call). Stop after four generation calls in total, or immediately on an error or uncertain result. If a request outcome is uncertain, check get_operation_status(requestId) rather than generating again as a status check.
- **Limited access** (interviewPrepIncluded is false). A three-question preview may be possible, not a brief or recruiter scripts. Do not substitute it for full prep. Explain that a new preview can use a daily preview slot. Only if no preview was saved and the user requested or accepted a preview, call get_operation_status() with no arguments to mint a fresh UUIDv7 requestId, then call generate_interview_prep once with the exact sessionId, requestId, and no sections. Never promise a remaining slot.
- **Unknown access.** Do not generate. Report any access, limit or failure message accurately without retrying.

## Present full or partial prep

1. Summarise only returned content. Give up to five useful points from companyBrief and up to five likely questions with a line on what a strong answer covers. If questions are on screen already, highlight one or two rather than repeating the whole card. Distinguish pending sections from unavailable ones. Show the requested sections in full on request.
2. If there are questions, offer a mock interview. If the user accepts, ask one question at a time, wait for their response and give specific feedback based on the guidance and brief. Stop when asked and close with strengths and one thing to practise.
3. Share the exact openUrl when returned. Do not construct a link or claim sections exist if the tool did not provide them.

## Rules

- Tools are named by their bare names (get_interview_prep, generate_interview_prep, get_operation_status, get_account_status, list_applications, list_tailoring_sessions). Depending on the client they carry a prefix such as mcp__plugin_workhunt_workhunt__ or a connector prefix; any workhunt tool with the matching bare name is the right one. If no workhunt tools are available at all, tell the user to connect workhunt (in Claude Code, run /mcp and sign in to "workhunt") and give them the setup guide, https://workhunt.ai/claude/. Do not try to do the task another way.
- Never delete anything. There are no delete tools; deleting and editing resume content happen in the workhunt app.
- Explain errors in plain words with any relevant workhunt link and do not retry the failed call. A definite “no saved prep” response can lead to the separate generation step only under the rules above.
- End with the workhunt link the last relevant tool returned (`openUrl`, `tailorUrl`, `editUrl` or `trackerUrl`) so the user can review or continue in workhunt.
- Dates go to tools as ISO 8601 (YYYY-MM-DD).
- Never invent facts about the company beyond the brief. If the user asks something the brief does not cover, say the brief does not cover it and suggest where they could check.
