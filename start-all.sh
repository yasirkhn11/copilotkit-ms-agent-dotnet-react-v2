#!/usr/bin/env bash
# HARNESS: starts MSAgentDotnet-React on its harness ports (QA-RULES §4: never 3000/8000).
#   8661 quickstart agent (backend/AGUIServer, doc: `dotnet run`; port 8000 hardcoded in Program.cs -> CHANGED to 8661)
#   8662-8664 page agents (.NET, backend/PageAgents: one server on all three ports; HARNESS)
#   3400 Next.js frontend; Copilot Runtime at /api/copilotkit
# OPENAI_API_KEY: .NET user secret locally (doc: `dotnet user-secrets set OPENAI_API_KEY ...`),
# environment variable in CI (ci/write-env.sh); builder.Configuration reads both.
cd "$(dirname "$0")"
mkdir -p logs
(cd backend/AGUIServer && dotnet run > ../../logs/backend-8661.log 2>&1) &
# ── PAGE AGENTS: one line per page backend (ports 8662-8669)
(cd backend/PageAgents && dotnet run > ../../logs/page-agents-8662-8664.log 2>&1) &
# ── END PAGE AGENTS
(cd frontend && npm run dev > ../logs/frontend-3400.log 2>&1) &
wait
