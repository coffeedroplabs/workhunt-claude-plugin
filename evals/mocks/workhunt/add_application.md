---
expect:
  company: string
  role: string
  status: [saved, tailored, applied, screening, interview, offer, rejected, withdrawn, ghosted]
---

{
  "id": "5f1c6d7e-8091-4a2b-b3c4-d5e6f7a8b9c0",
  "company": "{{input.company}}",
  "role": "{{input.role}}",
  "status": "{{input.status}}",
  "appliedDate": "{{input.appliedDate}}",
  "nextDate": "{{input.nextDate}}",
  "notes": "{{input.notes}}",
  "updatedAt": "2026-11-08T10:00:00+00:00",
  "sessionId": null,
  "resumeId": null,
  "trackerUrl": "https://app.workhunt.ai/applications?selected=5f1c6d7e-8091-4a2b-b3c4-d5e6f7a8b9c0",
  "timelineNotes": null,
  "nextTime": "{{input.nextTime}}",
  "nextStep": null,
  "postingUrl": "{{input.postingUrl}}",
  "jobDescriptionId": null,
  "archived": false
}
