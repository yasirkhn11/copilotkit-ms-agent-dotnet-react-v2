# Findings: CopilotKit docs, Microsoft Agent Framework (.NET) + React

Open doc defects for https://docs.copilotkit.ai/ms-agent-dotnet (React pages). Statuses and reasons come from the team testing doc (`team-testing-doc.docx`, section "Microsoft-agent-framework (.NET)" > "React Guides"); the harness builds every page verbatim.

Stack: `@copilotkit/react-core` / `@copilotkit/runtime` 1.90.x (npm latest in CI), `@ag-ui/client` 1.0.5 as the doc pins it, Next.js 16, React 19 · `Microsoft.Agents.AI.Hosting.AGUI.AspNetCore` 1.19.0-preview.260822.1, `Microsoft.Agents.AI.OpenAI` 1.19.0 · .NET SDK 10.0, Node 26, npm 11 · Microsoft Windows 11 · docs snapshot 2026-12-23.

## Dev blockers

### [Multimodal Attachments](https://docs.copilotkit.ai/ms-agent-dotnet/multimodal-attachments)

**#1** Marked failing in the team testing doc ("Not Working"); no further detail recorded.

### [State Streaming](https://docs.copilotkit.ai/ms-agent-dotnet/shared-state/streaming)

**#3** The backend and frontend code do not match (team doc: the tester had to write a frontend for the backend's step-progress state).

## Minor defects

### [State Rendering](https://docs.copilotkit.ai/ms-agent-dotnet/generative-ui/state-rendering)

**#2** The agent response is rendered only inside the chat, not in the app UI (team doc).

### [Sub-Agents](https://docs.copilotkit.ai/ms-agent-dotnet/multi-agent/subagents)

**#4** The agent response is rendered only inside the chat, not in the app UI (team doc).

## Minor notes

- [Quickstart](https://docs.copilotkit.ai/ms-agent-dotnet/quickstart): `Program.cs` hardcodes `app.Run("http://localhost:8000")`; there is no setting to change the port without editing the code.
- [Components as Tools](https://docs.copilotkit.ai/ms-agent-dotnet/generative-ui/tool-based): `bar-chart.tsx`, `pie-chart.tsx` and `suggestions.ts` are missing from the demo code (team doc).
- [Frontend Tools](https://docs.copilotkit.ai/ms-agent-dotnet/frontend-tools), [Components as Tools](https://docs.copilotkit.ai/ms-agent-dotnet/generative-ui/tool-based): `ChartAgent.cs` uses a bare `.AsIChatClient()`; every run with a frontend tool fails (OpenAI 400: tools conflict with the default `reasoning_effort`). The error says the fix; `CHANGED:` to the Quickstart's reasoning-effort `"none"` chain (`backend/PageAgents/Pages/ChartAgent.cs`). The same file is printed as a method with no class and an undeclared `_openAiClient`.

## Backend gaps (harness notes, statuses unchanged: they come from the team doc)

The guide pages' agents run in `backend/PageAgents` (8662-8664); each file in `Pages/` says what is verbatim. Where a page's .NET code cannot be built as printed, a labelled stand-in or shim fills the gap:
- [Tool Rendering](https://docs.copilotkit.ai/ms-agent-dotnet/generative-ui/tool-rendering): `agent/Program.cs` calls `MapAGUI` (no Hosting.AGUI release has it) and a dozen undefined factories, and stops inside `GetWeather`. Harness agent with only the page's `get_weather`.
- [A2UI fixed schema](https://docs.copilotkit.ai/ms-agent-dotnet/generative-ui/a2ui/fixed-schema), [useInterrupt](https://docs.copilotkit.ai/ms-agent-dotnet/human-in-the-loop/useInterrupt): call `ApiKeyResolver`, `AimockHeaderPolicy`, `.AsLunaChatClient()` and `SharedStateAgent`, defined on no page (shims in `Pages/DocGapShims.cs`); the A2UI listing stops before `DisplayFlight` returns.
- [Shared State](https://docs.copilotkit.ai/ms-agent-dotnet/shared-state): the `StateStreamingAgent` excerpt elides its core (`// ... run the inner agent and build the new state snapshot`); harness-authored middle.
- [Sub-Agents](https://docs.copilotkit.ai/ms-agent-dotnet/multi-agent/subagents): `SubagentsAgent.cs` is written against an older Microsoft.Agents.AI (`AgentThread`, `AgentRunResponse`, gone in 1.19.0) and does not compile; the Quickstart agent answers at `/subagents`, so no delegations appear.
- A2UI dynamic prints a Python `agent.py` on the .NET page; Open Generative UI, MCP Apps, JSON Render and Hashbrown print no .NET agent: stand-ins with the reference prompts (`Pages/StandInAgents.cs`).
