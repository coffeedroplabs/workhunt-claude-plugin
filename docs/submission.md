# workhunt Claude directory review and publication

A GitHub release publishes the ZIP, not a directory listing. The Git marketplace follows the repository's default branch. Anthropic's directory separately tracks a branch or tag for the plugin bundle and a URL for the connector. It is not the `claude-plugins-official` marketplace. See [Claude Code distribution](https://code.claude.com/docs/en/plugins/publish) and [Anthropic's two-listing instructions](https://claude.com/docs/directory/publish).

## Before merging or tagging

- Open [Submissions](https://claude.ai/directory/manage) in the Claude organization that owns workhunt. Check for both existing listings, including pending or rejected versions. Use the owning organization: the first organization to submit a repository folder controls its listing.
- Record the plugin's tracked branch or tag, current live commit, review state and auto-publish setting. A blank ref follows the default branch. Pushing a tracked branch can trigger a scan by webhook or scheduled check; disabling a webhook does **not** stop the scheduled check. After the first publication, a passing version can go live automatically. Confirm the release is approved for that audience before a push. If manual control is required, have the publisher turn off auto-publish first.
- For a tag-pinned listing, a new GitHub tag alone does not switch the listing. Under Settings, change the tracked tag only when authorized. That starts a scan, can cancel a pending publish request, and is unavailable during review. Never move or force a released tag.

## Prepare the exact version

1. Candidate is the public repo `coffeedroplabs/workhunt-claude-plugin`, plugin folder `plugins/workhunt`, with a non-reused manifest version. Run strict local marketplace and plugin checks plus the separate repository validator. Run approved fictional model evals with mocked tools only; a skipped eval is not a pass. Review the exact release ZIP, paths and SHA-256. Never include test fixtures, CI, scripts, personal data or credentials in the plugin.
2. Confirm the listing's documentation, support, privacy and terms; verify contact and ownership. The packaged client uses one fixed HTTPS workhunt MCP endpoint, no local server or credential setting. Verify the live connector separately using an authorized synthetic reviewer account: OAuth, transport, tool titles and read/write annotations, job posting links, duplicate/uncertain outcomes, and alignment of tool descriptions/IDs with the packaged skills. Verify the Claude endpoint lists 16 tools, offers no baseline import and accepts only job details and a request ID for `tailor_resume`. Check that setup, tailoring and fit sorting direct accounts without a baseline to WorkHunt Builder. Authorize the Claude URL separately from any existing connection.
3. Reconfirm required data-handling disclosures with the data owner from current public privacy materials and actual processing. Disclose search filters, job text or links, application data, identifiers and saved resume content returned to Claude. Baselines are saved in WorkHunt Builder. The Claude connector cannot import resumes from chat. Name the WorkHunt endpoint and describe processing, retention, deletion and eligibility as implemented. Do not copy historic processor or token lifetime claims into the portal. Prepare a seeded standard account with a saved baseline, invented roles and saved prep, eligible access for explicit test generation, and at least three working prompts. Do not put reviewer credentials in a repo, package, chat or report; the authorized owner supplies them through the approved review channel.

### Example reviewer prompts, for the synthetic account only

- “Use workhunt to get me set up.”
- “Show me the existing prep for my Lantern Transit interview.”
- “How is my application pipeline going? Don't change any stages.”
- “Tailor my saved WorkHunt resume to this fictional Lantern Transit ad: …” explicitly uses one session. Treat missing Prep generation as a separate approved request.

## Submit or update both listings

Use an eligible paid Claude publisher with the correct role and a linked GitHub account that can push to the repository. Continue an existing submission rather than starting a duplicate. Review the [Software Directory Policy](https://support.claude.com/en/articles/13145358-anthropic-software-directory-policy) and terms before submitting.

1. **MCP connector first.** In the [developer portal](https://claude.ai/directory/manage), confirm the existing [connector](https://claude.com/docs/connectors/building/submission) or submit the fixed URL `https://api.workhunt.ai/mcp/claude` once all API instances support it. Verify actual tool names, descriptions, annotations, auth, privacy and support in the portal. Fix missing or misleading tool descriptions on the server. Provide carousel screenshots and paired prompts if submitting an MCP App. Use a saved WorkHunt resume for all tailoring examples and screenshots.
2. **Plugin bundle second.** Submit `coffeedroplabs/workhunt-claude-plugin`, folder `plugins/workhunt`, not the repository root or the release ZIP. Use the same Claude organization and exact server URL so the listings can be paired. Choose the approved ref, run **Validate** in the portal, resolve all blocking findings in the [checklist](https://claude.com/docs/plugins/pre-submission-checklist) and verify the exact commit. The portal checks more than the CLI. Review listing details and data handling before submission. New desktop-extension (MCPB) listings are not the route for this plugin.
3. **Follow the review.** Check the plugin's Versions and Review tabs. For a rejected submission, address requested changes and use **Resubmit for review**. Otherwise a fix on the tracked branch can be scanned with **Check for new commits**. Only the plugin folder is scanned; keep installation commands in the repository README and eval cases outside that folder.
4. **Confirm publication.** Follow the [publication guide](https://claude.com/docs/plugins/submit) for the first Publish action and any reviewer step. Check both listings, the exact live plugin version, and an isolated test install. A passed scan is not publication. Keep the previous GitHub ZIP as a fallback and fix forward with a new version.

### Other distribution and sign-in options

The [Enterprise Plugins API](https://platform.claude.com/docs/en/release-notes/overview) manages an organization's private distribution. It does not publish this public directory listing. [Sign in with Claude](https://claude.com/docs/connectors/building/sign-in-with-claude) is a separate beta for a Verified remote connector. It requires a server-side integration and a Claude OAuth app. Neither option is required to install this package; keep using workhunt's existing sign-in flow.

### Listing references

- workhunt · Productivity · `plugins/workhunt/assets/icon.png`
- [Setup](https://workhunt.ai/claude/) · [Support](https://workhunt.ai/contact/) · [Privacy](https://workhunt.ai/privacy/) · [Terms](https://workhunt.ai/terms/)
- Suggested summary: Tailor a saved WorkHunt resume, request a cover letter, review interview prep and track applications with workhunt in Claude.
