# workhunt for Claude

Tailor your saved WorkHunt baseline resume to a job posting, request a matching cover letter or prepare for an interview for a tailored role, and review or update your workhunt application pipeline. See the [plugin README](plugins/workhunt/README.md) for skills, privacy and support.

## Install

### Claude on the web, Claude Desktop and Cowork

1. Open [Plugins](https://claude.ai/plugins). Some workspaces still show **Customize → Plugins** during the [rollout](https://support.claude.com/en/articles/17740565-manage-plugins-skills-and-connectors-from-one-plugins-page).
2. Choose **Add → Add marketplace → Add from a repository**, enter `coffeedroplabs/workhunt-claude-plugin`, then add workhunt. Alternatively, download `workhunt-plugin.zip` from the [GitHub releases](https://github.com/coffeedroplabs/workhunt-claude-plugin/releases) and use **Add → Upload plugin**. Use the plugin ZIP, not GitHub's source archive. Upload a new copy for manual updates. Your organization may restrict these options.
3. Open workhunt's plugin page. Under **Connectors**, connect workhunt and approve it on workhunt's own sign-in page. Ask “Use workhunt to get me set up.” If you need a baseline, save one in [WorkHunt Builder](https://app.workhunt.ai/builder). Share only the job posting text or a public job link for tailoring.

An account install can sync to Claude Code when you sign in with the same Claude account and organization. The six skills use the Claude connector at `https://api.workhunt.ai/mcp/claude`. If a custom connection already uses this URL, keep it. If it uses the older endpoint, approve the new URL separately. Neither approving a new connection nor removing the plugin revokes an existing connection. Disconnect it in Claude to revoke access.

### Claude Code marketplace

For a machine-only install, run this in Claude Code (2.1.275 or newer):

```
/plugin install workhunt --marketplace coffeedroplabs/workhunt-claude-plugin
```

Or use the two shell commands:

```sh
claude plugin marketplace add coffeedroplabs/workhunt-claude-plugin
claude plugin install workhunt@workhunt
```

Open `/mcp` and connect workhunt. Update an existing Git marketplace install with `claude plugin update workhunt@workhunt`. Auto-update is off by default for this marketplace. If HTTP tools disappear after a network interruption, [Claude Code 2.1.348](https://code.claude.com/docs/en/changelog#2-1-348) fixes a regression in 2.1.347. Check connection status before trying again; never resubmit a paid request simply to find out whether it ran.

An Anthropic directory listing is separate from these installation routes. See Anthropic's [platform table](https://claude.com/docs/plugins/platform-support) and [install guide](https://support.claude.com/en/articles/13837440-use-plugins-in-claude).

## Development and release

- The plugin lives in `plugins/workhunt/`. Only this folder goes in the release ZIP. Keep evals, tool mocks, CI and scripts outside it. The root `.claude-plugin/marketplace.json` is the Git marketplace, not the plugin upload manifest.
- Use a supported recent Claude Code CLI. For validation of MCP entries and the directory listing fields, use version 2.1.281 or newer. Run `claude plugin validate . --strict`, `claude plugin validate plugins/workhunt --strict --profile directory` where the profile is available, and `./scripts/check-plugin.sh`. Local checks do not replace the developer portal's validation or review.
- Eval cases live under `evals/`. The runner copies them into an ignored plugin eval folder. Tools use mocks, but the Claude agents and judge still use billable Claude inference. Run without production connectors and only with approval. For a focused run, use `./scripts/run-evals.sh --case <name> --runs 1 --ablation none --no-publish`. Reconfirm the tool contract before release independently; `_tools.json` is a versioned fixture, not a live guarantee.
- Increment only the plugin manifest's version (the marketplace defers to it), add a dated CHANGELOG entry, validate both manifests, and run approved fictional evals. Treat a skipped model eval as unverified even if the workflow is green.
- Check the [directory tracking and publish settings](docs/submission.md) **before merging**: a merge to the tracked branch can start an automatic update. After release approval, merge the reviewed commit and create `workhunt--v<version>` with `claude plugin tag --push plugins/workhunt`. That tag triggers the existing GitHub publishing workflow. Check the release tag, ZIP contents and digest. For an Anthropic listing, follow [the separate directory runbook](docs/submission.md) and verify the exact approved version actually goes live there.

## License

MIT. [Claude AI Directory](https://www.claudeai.directory/launches/workhunt) is a separate community site, not Anthropic approval.
