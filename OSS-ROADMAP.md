# Open-source roadmap

Goal: make this GitHub account a real open-source footprint, and qualify for the [Claude for Open Source Program](https://claude.com/contact-sales/claude-for-oss) honestly, by meeting at least one of its criteria with real work.

Track progress any time with:

```bash
scripts/oss-progress.sh
```

## Where things stand (7 December 2026)

| Criterion | Bar | Now |
|---|---|---|
| Active contributor | 100 merged PRs to repos you don't own, last 12 months | 0 |
| Community builder | 20 outside contributors with merged PRs to one repo, last 12 months | 0 (best repo) |
| Maintainer | 500 dependent repos, 100 dependent packages or 200k monthly downloads | No published packages |
| Core contributor | Committer on a recognised foundation project | No |
| Critical infrastructure | OpenSSF criticality score 0.4+ | No |

Seven repositories are public. The rest hold business code, private data or payments and stay private.

## The plan: two tracks, run in parallel

### Track 1: Community builder, through AI Download Center

AI Download Center is the right repo for this: the whole catalog is one JSON file, so a first contribution takes about five minutes and needs no code knowledge. 20 outside contributors in 12 months is reachable.

1. **Done:** contributor guide, credits list, `scripts/catalog-gaps.mjs` and ten good-first-issue drafts ([docs/good-first-issues.md](https://github.com/joshuawayzwright/ai-download-center/blob/main/docs/good-first-issues.md)).
2. Open those ten issues with the `good first issue` label. Keep about ten open at all times.
3. Add repository topics so first-timers find it: `good-first-issue`, `first-timers-only`, `ai-tools`, `awesome-list`, `open-source`, `hacktoberfest` (October only).
4. Share it where first-timers look for issues: [goodfirstissue.dev](https://goodfirstissue.dev/), [up-for-grabs.net](https://up-for-grabs.net/), r/opensource and the YouTube and TikTok channels.
5. Review every pull request within 48 hours and credit each contributor in the README. Fast, friendly reviews are what bring contributors back.
6. **Consider:** move SOLO's app code out of this repo into `solo-ai-backend` and `solo-ai-mobile`. A directory repo that also holds another business's app confuses contributors.

### Track 2: Active contributor, through your own PRs to other projects

100 merged PRs in 12 months works out to about two a week. Only real, useful fixes count. Low-effort PRs get closed and hurt your reputation with maintainers.

Work on tools you already use: Vercel, Supabase, n8n, Stripe SDKs, Next.js, Kotlin and Compose libraries, and the AI tools in your own catalog. Good sources of work:

- Docs fixes: wrong commands, broken examples, outdated steps you hit yourself. These merge fastest.
- `good first issue` and `help wanted` labels in those repos.
- Bugs you find while building SOLO, Jarvis or the WrightWayz site. Fix them upstream, not with a local workaround.

Weekly rhythm: one docs fix and one code fix. Log each in the table below.

### Later: Maintainer track

When something in your private repos would help other developers, extract it as a small, focused, MIT-licensed package with tests and CI. Candidates:

- The Australian sole-trader rate logic behind the calculator (super, GST, unbillable hours) as an npm package.
- Agent hooks from Jarvis, if they generalise.

Publishing a package is public and permanent, so each one gets its own decision.

## Rules

- No spam PRs, no fake accounts and no inflated numbers. The application asks for real evidence, and maintainers remember.
- Never move business, payment or personal data into a public repo. WrightWayz data stays private.
- Apply once one criterion is genuinely met, or when a project of yours is something the ecosystem quietly depends on.

## Contribution log

| Date | Repo | PR | Merged |
|---|---|---|---|
| | | | |
