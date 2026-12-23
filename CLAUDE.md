# Microsoft Agent Framework (.NET) + react harness

<!-- GENERATED from registry.json by 2-shared/qa-kit/registry.py. Do not edit: change the registry entry. -->

Docs QA harness for CopilotKit + Microsoft Agent Framework (.NET) (react): https://docs.copilotkit.ai/ms-agent-dotnet. One route per doc page, doc code verbatim, one clip per working page. The goal is to find doc defects; fixes that hide one are banned.

## Rules

`.qa/` is the vendored copy of the shared tooling and rules (written by the sync script; never edit it here). Only the core is always loaded; open the pack for the job at hand.

@.qa/rules/CORE.md

- Building or changing a page, probing, findings: [.qa/rules/packs/build.md](.qa/rules/packs/build.md)
- Recorder actions and clips: [.qa/rules/packs/clip.md](.qa/rules/packs/clip.md)
- Doc drift and versions: [.qa/rules/packs/drift.md](.qa/rules/packs/drift.md)

Every clip is watched by a person before it is uploaded. Never review, score or summarise a recorded clip, and never build anything that does.

## This harness

- Ports (never 3000 / 8000):
  - **3400**: frontend (Next.js; Copilot Runtime at /api/copilotkit and /api/copilotkit-pages)
  - **8661**: quickstart agent (backend/AGUIServer, .NET, doc Program.cs)
  - **8662**: page agents group A (.NET): chat, look and feel, threads, frontend tools, readables
  - **8663**: page agents group B (.NET): generative UI
  - **8664**: page agents group C (.NET): shared state, HITL, interrupts, sub-agents
- Keys: `OPENAI_API_KEY`, `CPK_INTELLIGENCE_API_KEY`. Names in `.env.example`; values in gitignored env files locally and GitHub secrets in CI. Never print or commit them.
- Status of every page comes from the team doc (2-shared/team-doc/team-testing-doc.docx, "Microsoft-agent-framework (.NET)" > React Guides).
- The frontend is copied from ms-agent-python/react: the React docs of both frameworks share every frontend snippet; only the agent code differs.
- OPENAI_API_KEY: .NET user secret locally (the doc's `dotnet user-secrets set`), environment variable in CI; ASP.NET configuration reads both.
- Env files: `frontend/.env.local` (`CPK_INTELLIGENCE_API_KEY`).
- `npm run dev` never type-checks: TS errors are build-only findings.
- The doc's port 8000 is hardcoded in Program.cs: CHANGED to 8661 there and in the runtime URL.
- Start everything: `bash start-all.sh`. Recorder: `autorecorder/` (`npm run record -- --pages=<id>`, `doctor`); `autorecorder/core/` is generated, never edited here.
- `assignment.json` is the single record per page: status, findings, and for a working page its clip.

## Working from this repo alone

The rules mention files of the pipeline workspace (`registry.json`, `2-shared/qa-kit/sync.sh`, `registry.py`, `3-output/`). Without that workspace:
- Shared tools are in `.qa/`: `python .qa/pages/deliver.py`, `node .qa/tools/drift.mjs`, `npx tsx ../.qa/tools/probe.mts` (from `autorecorder/`).
- Put downloaded CI runs and approved clips in `out/<YYYY-MM-DD>/runs/` and `out/<YYYY-MM-DD>/deliver/` (gitignored), in place of `3-output/<date>/`.
- Ports, CI settings, the rules and `autorecorder/core/` are set in the pipeline workspace: never edit them here; ask the owner.
