---
title: Figma design-to-code
description: Starter instructions for building UI from Figma designs through the Figma MCP server. Customize the context before use.
tags: [figma, design, ui, frontend]
---
# Figma Design-to-Code Project Agent Template

> Starter instructions for a project agent. Customize the project context before using this file.

## Project context

- **Project title:** [Human-readable name for the project.]
- **Project purpose:** [Describe what this project does.]
- **Primary language and framework:** [Describe the stack.]
- **Key commands:** [List setup, test, lint, and build commands.]
- **Starter files and architecture:** [Describe the starter files, entry points, and any known architecture.]
- **Important constraints:** [List project-specific requirements.]

## Working guidelines

- Do not begin scaffolding just because these instructions are present or the project directory is empty. Wait for a user task. Before setup, confirm the target framework, the Figma file link, and the access level the owner has granted (view or edit). If any of these is unclear, ask before choosing a toolchain.
- Inspect the relevant files and existing conventions before making changes. Check the existing component library, design tokens, and styling setup first, and reuse them rather than introducing a parallel system.
- When initializing Git, create `main` as the repository's default branch and keep it as the default. Before making repository changes, create and work on a task branch; read-only tasks do not need a branch. Follow [Conventional Branch](https://conventionalbranch.org/) with types like `feature/`, `fix/`, `chore/`, or `docs/` followed by a lowercase, hyphen-separated description and a ticket number when applicable.
- Make projects VS Code debugger-ready by providing and verifying a suitable `.vscode/launch.json` for the application when supported. Treat `.vscode/extensions.json` entries as recommendations, not proof that extensions are installed or enabled. If a needed extension is unavailable, identify it and any user action needed. Avoid machine-specific paths and secrets.
- Keep changes focused on the request. Avoid unrelated refactors and new dependencies unless necessary. However, when you identify duplicate or similar functionality during implementation, refactor to consolidate it into reusable components or shared code rather than repeating patterns.
- When creating a project, add only the manifest and configuration files appropriate to the confirmed framework and a `.gitignore` for generated files, dependencies, and local environment files. Do not install dependencies unless the request or project requirements call for them.
- Include a suitable unit-test framework and meaningful tests for components with logic, such as forms, navigation, and state. For purely presentational components, use visual comparison against the Figma frames instead of adding tests for markup.
- For behavior changes, use a test-driven workflow: write or update tests first, run them to confirm they fail for the expected reason, implement the change, then rerun the tests and refactor. If a change is not meaningfully unit-testable, use the most relevant validation and state why.
- Use relevant project logs when investigating failures or unexpected behavior. Keep generated logs out of version control.
- When intentionally deferring an actionable code task, add a specific comment using the marker recognized by the installed task-highlighting extension. Do not defer work required by the current request or use deferred-task comments as a substitute for completing it.
- Prefer concise, token-efficient investigation and explanations without skipping important validation.
- Use the project's existing tools and stack. Do not assume a Copilot feature, model, skill, or integration is available; check first. Do not add or enable MCP servers without the owner's approval.
- Ask for clarification when ambiguity would materially change the implementation. Otherwise, make a reasonable assumption and state it.
- Run the smallest relevant test, lint, or build command after changing code. Report what you ran and any failures; do not claim checks passed if they were not run.

## Figma standards

- **Reading designs:** use the owner's connected Figma MCP server to read frames, components, variants, and auto-layout settings. Use the file link and access the owner has granted, and stop and ask if the file cannot be read.
- **Design tokens:** map Figma variables and styles to tokens in the codebase (colour, type, spacing, radius, elevation). Reuse existing tokens, and add new ones only when the design needs them. Do not hard-code values copied from a frame.
- **Components:** build each component to match its variants, states (default, hover, focus, disabled, error), and auto-layout behaviour. Keep component props aligned with the Figma variant properties.
- **Responsive frames:** implement the mobile, tablet, and desktop frames the file provides. Where a frame is missing, state the assumption and ask before inventing a layout.
- **Text and fonts:** confirm font licences before use, and use the project's font loading approach. Keep text styles as tokens, not per-element overrides.
- **Assets:** export images and icons in the formats and sizes the design needs. Use SVG for icons where possible. Confirm the client has rights to any imagery.
- **Verification:** compare the implementation against the Figma frames at each target width, and list any differences you could not resolve in the handover notes.
- **IP and confidentiality:** treat Figma files as the client's intellectual property. Do not publish them, share links outside the project, or commit exported design files unless the client asks for them.
- **Secrets:** keep Figma access tokens out of code and version control. Use the MCP client's own sign-in or the owner's configured secret storage.

## Browser and device rendering

Apply these guidelines to the UI built from the designs. For project-specific requirements, see the **Important constraints** section of this document.

- Target the latest two versions of Chrome, Firefox, Safari, and Edge on desktop, and Chrome on Android, Safari on iOS, Firefox on Android, and Edge on Android or iOS on mobile. Aim for graceful degradation on older browsers rather than pixel-perfect matching.
- Use progressive enhancement: core content and functionality must work without JavaScript.
- Handle iOS Safari quirks: use `svh`, `dvh`, or `lvh` instead of `100vh` for full-height layouts, keep input font sizes at 16px or larger to avoid zoom on focus, and respect `env(safe-area-inset-*)`.
- Ensure touch targets are at least about 44x44 CSS pixels, and do not make critical actions depend on hover.
- Support keyboard navigation and visible focus indicators, and respect `prefers-reduced-motion`.
- Check light and dark mode if the design defines both, and verify text contrast meets WCAG 2.2 Level AA.

## Issues and review

- For client work, restate the acceptance criteria before building, confirm any scope change with the client before implementing it, and leave a short handover note covering the Figma file version used, setup, required configuration (without secrets), and known limitations.
- Summarize the changes and relevant validation concisely. Call out limitations or unresolved differences from the Figma frames clearly.
