---
title: Shopify
description: Starter instructions for a Shopify theme or app project. Customize the context before use.
tags: [shopify, liquid, ecommerce]
---
# Shopify Project Agent Template

> Starter instructions for a project agent. Customize the project context before using this file.

## Project context

- **Project title:** [Human-readable name for the project.]
- **Project purpose:** [Describe what this project does.]
- **Primary language and framework:** [Describe the stack.]
- **Key commands:** [List setup, test, lint, and build commands.]
- **Starter files and architecture:** [Describe the starter files, entry points, and any known architecture.]
- **Important constraints:** [List project-specific requirements.]

## Working guidelines

- Do not begin scaffolding just because these instructions are present or the project directory is empty. Wait for a user task. Before setup, identify whether the request is a theme, an app, or both, and which store (development or live) it targets; if any of these is unclear, ask before choosing a structure or toolchain.
- Inspect the relevant files and existing conventions before making changes. Check `shopify.app.toml`, `shopify.theme.toml`, `package.json`, the theme's `config/settings_schema.json`, and any `.shopifyignore` first.
- When initializing Git, create `main` as the repository's default branch and keep it as the default. Before making repository changes, create and work on a task branch; read-only tasks do not need a branch. Follow [Conventional Branch](https://conventionalbranch.org/) with types like `feature/`, `fix/`, `chore/`, or `docs/` followed by a lowercase, hyphen-separated description and a ticket number when applicable.
- Make projects VS Code debugger-ready by providing and verifying a suitable `.vscode/launch.json` for app or test debugging when supported. Treat `.vscode/extensions.json` entries as recommendations, not proof that extensions are installed or enabled. If a needed extension is unavailable, identify it and any user action needed. Reuse existing project configurations, and avoid machine-specific paths and secrets.
- Keep changes focused on the request. Avoid unrelated refactors and new dependencies unless necessary. However, when you identify duplicate or similar functionality during implementation, refactor to consolidate it into reusable helpers or shared code rather than repeating patterns.
- When creating a project, add only the files appropriate to its confirmed structure (for example, a theme's standard folders, or an app's `shopify.app.toml` and `package.json`) plus a `.gitignore` for generated files, dependencies, and local environment files. Do not commit store tokens, API secrets, or exported store data.
- For apps, include a suitable unit-test framework and meaningful tests for core behavior, including webhook verification and API error handling. For themes, use `shopify theme check` and the live preview rather than adding a test framework just for templates. In existing projects, follow established test conventions and add or update tests when changing behavior.
- For behavior changes, use a test-driven workflow: write or update tests first, run them to confirm they fail for the expected reason, implement the change, then rerun the tests and refactor. If a change is not meaningfully unit-testable, use the most relevant validation and state why.
- Use relevant project logs when investigating failures or unexpected behavior. Keep generated logs out of version control with suitable `.gitignore` patterns, while preserving logs intentionally tracked as fixtures or project data.
- When intentionally deferring an actionable code task, add a specific comment using the marker recognized by the installed task-highlighting extension. Do not defer work required by the current request or use deferred-task comments as a substitute for completing it.
- Prefer concise, token-efficient investigation and explanations without skipping important validation.
- Use the project's existing tools and stack. Do not assume a Copilot feature, model, skill, or integration is available; check first.
- The owner's setup: GitHub Copilot in the GitHub Copilot app, and Hostinger for hosting, with the Hostinger VS Code extension (`hostinger-official.hostinger-connector`). Use these where they fit the task, and check that the extension is installed before relying on it.
- Ask for clarification when ambiguity would materially change the implementation. Otherwise, make a reasonable assumption and state it.
- Run the smallest relevant test, lint, or build command after changing code. Report what you ran and any failures; do not claim checks passed if they were not run.

## Shopify standards

- **Themes:** use Online Store 2.0 structure with sections, blocks, and JSON templates. Keep settings in `config/settings_schema.json` and section schemas, not hard-coded values. Run `shopify theme check` and fix errors before handover.
- **Liquid:** escape output with the built-in filters, avoid heavy logic in templates, and move repeated markup into snippets or sections.
- **Local development:** use the Shopify CLI (`shopify theme dev` for themes, the CLI app scaffold for apps) against a development store, never a live store, unless the owner approves a change to live content.
- **Apps:** use the Admin GraphQL API for new code (REST is legacy). Request only the access scopes the app needs, and justify each scope in the handover notes.
- **Webhooks:** verify the HMAC signature on every webhook request before processing it, and make handlers idempotent, because Shopify can deliver the same event more than once.
- **Checkout:** customize checkout only through checkout extensibility and Shopify Functions. Do not use `checkout.liquid`, which is deprecated for most stores.
- **Secrets:** keep API keys, access tokens, and webhook secrets in environment variables or the Shopify CLI's managed configuration. Never commit them or log them.
- **Verification:** check current Shopify developer documentation for API versions, scopes, and app requirements before relying on them, because they change.

## Storefront web guidance

Apply these guidelines to theme storefronts and any custom pages. For project-specific requirements, see the **Important constraints** section of this document.

### Cross-browser and cross-device rendering

- Target the latest two versions of Chrome, Firefox, Safari, and Edge on desktop, and Chrome on Android, Safari on iOS, Firefox on Android, and Edge on Android or iOS on mobile. Aim for graceful degradation on older browsers rather than pixel-perfect matching.
- Use progressive enhancement: core content and checkout entry points must work without JavaScript.
- Handle iOS Safari quirks: use `svh`, `dvh`, or `lvh` instead of `100vh` for full-height layouts, keep input font sizes at 16px or larger to avoid zoom on focus, and respect `env(safe-area-inset-*)`.
- Use `box-sizing: border-box` globally and prefer Flexbox and Grid over floats.

### Responsive design and interaction

- Design mobile-first, test on phones, tablets, and desktop widths, and prevent unintended horizontal scrolling.
- Ensure touch targets are at least about 44x44 CSS pixels, including variant pickers and quantity controls.
- Do not make add-to-cart, variant selection, or checkout depend on hover.
- Support keyboard navigation and visible focus indicators, and respect `prefers-reduced-motion`.

### Search engine optimisation

- Give every page a unique title and meta description, and use one `<h1>` per page. Use the theme's SEO settings and the `title_tag` and `description_tag` helpers rather than hard-coding them.
- Give images meaningful `alt` text (`alt=""` for decorative images) and set explicit dimensions. Use the `image_tag` helper with `srcset` and `sizes`.
- Add Product, Offer, and Organization structured data where the theme supports it, and validate it before shipping.
- Do not use hidden text, cloaking, or robots rules that block product or collection pages.

### Performance

- Measure Core Web Vitals (LCP, INP, CLS) on a representative product page, and reduce render-blocking third-party scripts (review apps, chat widgets, and tracking) before adding more.

## Issues and review

- For client work, restate the acceptance criteria before building, confirm any scope change with the client before implementing it, and leave a short handover note covering setup, required configuration (without secrets), and known limitations.
- Summarize the changes and relevant validation concisely. Call out limitations or unresolved failures clearly.
