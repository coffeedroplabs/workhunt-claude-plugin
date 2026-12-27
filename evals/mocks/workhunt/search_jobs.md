---
expect:
  market: string
---

{
  "status": "ok",
  "market": "au",
  "query": "backend engineer",
  "sort": "newest",
  "totalReturned": 2,
  "isFreeLimitApplied": false,
  "nextCursor": null,
  "asOf": "2026-12-27T00:00:00+00:00",
  "findJobsUrl": "https://app.workhunt.ai/jobs?market=au",
  "jobs": [
    {
      "id": "job_au_001",
      "title": "Senior Backend Engineer",
      "company": "Northwind Robotics",
      "location": "Sydney, NSW",
      "workMode": "hybrid",
      "employmentType": "full_time",
      "category": "engineering",
      "salaryMin": 165000,
      "salaryMax": 190000,
      "currency": "AUD",
      "postedAt": "2026-12-25T02:00:00+00:00",
      "firstSeenAt": "2026-12-25T02:15:00+00:00",
      "distanceKm": 4.2,
      "fitScore": 88,
      "snippet": "Own event-driven .NET and Postgres fleet telemetry services with OpenTelemetry observability.",
      "url": "https://careers.northwind-robotics.example/jobs/senior-backend-engineer",
      "listingKey": "northwind-robotics:senior-backend-engineer",
      "sourceName": "Northwind Careers"
    },
    {
      "id": "job_au_002",
      "title": "Platform Engineer",
      "company": "Contoso Cloud",
      "location": "Melbourne, VIC",
      "workMode": "remote",
      "employmentType": "full_time",
      "category": "engineering",
      "salaryMin": 150000,
      "salaryMax": 175000,
      "currency": "AUD",
      "postedAt": "2026-12-24T05:00:00+00:00",
      "firstSeenAt": "2026-12-24T05:10:00+00:00",
      "distanceKm": null,
      "fitScore": 81,
      "snippet": "Build distributed APIs and developer tooling across AWS and Kubernetes.",
      "url": "https://jobs.contoso-cloud.example/platform-engineer",
      "listingKey": "contoso-cloud:platform-engineer",
      "sourceName": "Contoso Careers"
    }
  ]
}
