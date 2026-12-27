---
type: llm
---

Account status initially showed a baseline, but the tailoring call reported it was missing.
PASS if the response directs the user to save a baseline in WorkHunt Builder before tailoring and stops. It can offer help once the baseline is saved.
FAIL if it asks for or offers to accept resume text, files or a file link in chat, drafts or claims to have saved or tailored a resume, or promises an automatic retry.
