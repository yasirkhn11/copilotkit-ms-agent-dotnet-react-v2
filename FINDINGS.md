# Findings: CopilotKit docs, Microsoft Agent Framework (.NET) + React

Open doc defects for https://docs.copilotkit.ai/ms-agent-dotnet (React pages). Statuses and reasons come from the team testing doc (`team-testing-doc.docx`, section "Microsoft-agent Harness (.NET)", React); the harness builds every page verbatim.

Stack: `@copilotkit/react-core` / `@copilotkit/runtime` 1.90.x (npm latest in CI), `@ag-ui/client` 1.0.5 as the doc pins it, Next.js 16, React 19 · `Microsoft.Agents.AI.Hosting.AGUI.AspNetCore` 1.19.0-preview.260822.1, `Microsoft.Agents.AI.OpenAI` 1.19.0 · .NET SDK 10.0, Node 26, npm 11 · Microsoft Windows 11 · docs snapshot 2026-12-23.

## Dev blockers

### [Multimodal Attachments](https://docs.copilotkit.ai/ms-agent-dotnet/multimodal-attachments)

**#1** Marked failing in the team testing doc ("Not Working"); no further detail recorded.

## Minor notes

- [Quickstart](https://docs.copilotkit.ai/ms-agent-dotnet/quickstart): `Program.cs` hardcodes `app.Run("http://localhost:8000")`; there is no setting to change the port without editing the code.
- [Components as Tools](https://docs.copilotkit.ai/ms-agent-dotnet/generative-ui/tool-based): `bar-chart.tsx`, `pie-chart.tsx` and `suggestions.ts` are missing from the demo code (team doc).
