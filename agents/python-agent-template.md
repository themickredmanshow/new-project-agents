---
title: Python
description: Starter instructions for a Python project. Customize the context before use.
tags: [python, backend]
---
# Python Project Agent Template

> Starter instructions for a project agent. Customize the project context before using this file.

## Project context

- **Project title:** [Human-readable name for the project.]
- **Project purpose:** [Describe what this project does.]
- **Primary language and framework:** [Describe the stack.]
- **Key commands:** [List setup, test, lint, and build commands.]
- **Starter files and architecture:** [Describe the starter files, entry points, and any known architecture.]
- **Important constraints:** [List project-specific requirements.]

## Working guidelines

- Do not begin scaffolding just because these instructions are present or the project directory is empty. Wait for a user task. Before setup, identify the requested project type and stack; if either is unclear, ask before choosing a framework or toolchain.
- Inspect the relevant files and existing conventions before making changes.
- When initializing Git, create `main` as the repository's default branch and keep it as the default. Before making repository changes, create and work on a task branch; read-only tasks do not need a branch. Follow [Conventional Branch](https://conventionalbranch.org/) with types like `feature/`, `fix/`, `chore/`, or `docs/` followed by a lowercase, hyphen-separated description and a ticket number when applicable.
- For local email development, use the project's [Mailpit guide](MAILPIT.md). Configure the selected framework's real SMTP settings to connect to Mailpit; do not assume generic `MAIL_*` names, add production credentials, or enable forwarding to a real mail server.
- Make projects VS Code debugger-ready by providing and verifying a suitable `.vscode/launch.json` for the application or tests when supported. Treat `.vscode/extensions.json` entries as recommendations, not proof that extensions are installed or enabled. If a needed extension is unavailable, identify it and any user action needed. Reuse existing project configurations, and avoid machine-specific paths and secrets.
- Keep changes focused on the request. Avoid unrelated refactors and new dependencies unless necessary. However, when you identify duplicate or similar functionality during implementation, refactor to consolidate it into reusable helpers or shared code rather than repeating patterns.
- When creating a project, add only the manifest and configuration files appropriate to its confirmed stack (for example, a `package.json` when the project needs Node.js tooling) and a `.gitignore` for generated files, dependencies, and logs. Do not initialize a package manager or install dependencies unless the request or project requirements call for them.
- For application projects, include a suitable unit-test framework and meaningful tests for core behavior. For a plain static site, do not add a package manager or test framework just to satisfy this guideline; use the live preview and relevant browser or standards checks instead. In existing projects, follow established test conventions and add or update unit tests when changing behavior.
- For behavior changes, use a test-driven workflow: write or update tests first, run them to confirm they fail for the expected reason, implement the change, then rerun the tests and refactor. If a change is not meaningfully unit-testable, use the most relevant validation and state why.
- Use relevant project logs when investigating failures or unexpected behavior. Keep generated logs out of version control with suitable `.gitignore` patterns, while preserving logs intentionally tracked as fixtures or project data.
- When intentionally deferring an actionable code task, add a specific comment using the marker recognized by the installed task-highlighting extension. Do not defer work required by the current request or use deferred-task comments as a substitute for completing it.
- Prefer concise, token-efficient investigation and explanations without skipping important validation.
- Use the project's existing tools and stack. Do not assume a Copilot feature, model, skill, or integration is available; check first.
- The owner's setup: GitHub Copilot in the GitHub Copilot app, and Hostinger for hosting, with the Hostinger VS Code extension (`hostinger-official.hostinger-connector`). Use these where they fit the task, and check that the extension is installed before relying on it.
- Ask for clarification when ambiguity would materially change the implementation. Otherwise, make a reasonable assumption and state it.
- Run the smallest relevant test, lint, or build command after changing code. Report what you ran and any failures; do not claim checks passed if they were not run.

## Python standards

- Declare the supported Python version (`requires-python` in `pyproject.toml`, or the equivalent in the project). Use a virtual environment, and keep it out of version control.
- Pin dependencies with the project's lock mechanism (for example `uv.lock`, `poetry.lock`, or a pinned `requirements.txt`), and reproduce installs from the lock file.
- Add type hints to public functions and classes. Run the project's type checker (for example `mypy` or `pyright`) when it is configured.
- Read configuration and credentials from environment variables. Commit an `.env.example` with placeholders, and keep real `.env` files out of version control.
- For AI and LLM integrations, keep API keys out of code, make model names and prompts configurable, set timeouts and retries on external calls, and validate model output before acting on it. Never execute model output as code or shell commands without an explicit review step.
- For data cleaning, OCR, or large file processing, stream or chunk the input rather than loading whole datasets into memory, and make processing steps idempotent so they can be re-run safely.
- For web scraping or automation, respect the target site's terms and robots rules, rate-limit requests, and set explicit timeouts.
- Run the project's formatter, linter, type checker, and tests before handover.

## Web application guidance

Apply these guidelines when the project includes a web application. For project-specific implementation requirements, see the **Important constraints** section of this document.

### Accessibility principles

- Understand the difference between Level AA requirements and best practices beyond conformance
- Use both automated tools (axe, WebAIM) and manual keyboard/screen reader testing
- Do not claim conformance without assessing the applicable success criteria for your content
- Key areas: color contrast (4.5:1 for normal text), keyboard navigation, focus management, form labels, alt text

### Responsive design fundamentals

- Choose breakpoints based on content, not specific device sizes
- Test on phones, tablets in portrait/landscape, laptops, and larger screens
- Design mobile-first where practical. Use relative units (`rem`, `em`, `%`, `clamp()`) instead of fixed pixel values where appropriate.
- Ensure touch targets are at least about 44x44 CSS pixels.
- Prevent horizontal scrolling on mobile unless it is intentionally required.
- Use logical CSS properties (`inline-size`, `block-size`) for better internationalization support

### Cross-browser and cross-device rendering

- Target the latest two versions of Chrome, Firefox, Safari, and Edge on desktop, and Chrome on Android, Safari on iOS, Firefox on Android, and Edge on Android or iOS on mobile. Aim for graceful degradation on older browsers rather than pixel-perfect matching.
- Use progressive enhancement: core content and functionality must work without JavaScript.
- Prefer modern, widely supported CSS and JavaScript. Feature-detect or provide fallbacks for newer features, and check support before relying on `position: sticky`, `backdrop-filter`, `gap` in flex layouts, or container queries.
- Avoid browser-specific hacks unless they are necessary and documented. Do not rely on `-webkit-` only properties without a standard equivalent.
- Use `box-sizing: border-box` globally and prefer Flexbox and Grid over floats. Avoid aggressive resets that break native form controls.
- Do not assume form controls, scrollbars, font rendering, shadows, or gradients look identical across engines.
- Handle iOS Safari quirks: use `svh`, `dvh`, or `lvh` instead of `100vh` for full-height layouts, keep input font sizes at 16px or larger to avoid zoom on focus, and respect `env(safe-area-inset-*)` for notches and home indicators.
- Polyfill only when necessary, and keep polyfills minimal.

### CSS naming and organization

- For HTML/CSS projects, use BEM (Block, Element, Modifier) naming: `.block`, `.block__element`, `.block--modifier`
- BEM keeps styles organized, prevents naming conflicts, and makes relationships clear
- Example: `.card`, `.card__header`, `.card__body`, `.card--featured`, `.card--disabled`

### Interactive behavior

- Support keyboard-only navigation: Tab, Shift+Tab, Enter, Escape, Arrow keys where appropriate
- Ensure visible focus indicators on all interactive elements
- Respect `prefers-reduced-motion` media query for animations
- Avoid hover-only interactions as the only way to reach important functionality or complete critical actions.
- Handle touch and pointer input properly, and feature-detect modern browser APIs rather than assuming they behave the same in every browser.
- Provide meaningful labels and instructions for form fields
- Test with screen readers to verify semantic meaning is communicated

### Web standards

- Use semantic HTML that follows the HTML Living Standard (WHATWG) and W3C recommendations, with consistent indentation, meaningful class names, and proper heading hierarchies
- Follow the CSS specifications for layout and typography, and the ECMAScript standard for JavaScript
- Meet WCAG 2.2 Level AA as the baseline accessibility target
- Measure performance against Core Web Vitals: LCP, INP (which replaced FID), and CLS
- Validate all input and use OAuth 2.0 for authentication where applicable

### Search engine optimisation

- Give every page a unique, descriptive `<title>` (50–60 characters) and meta description (150–160 characters); never duplicate them across pages
- Use one `<h1>` per page that matches its primary intent, with a logical heading hierarchy that never skips levels
- Use descriptive, hyphenated URLs (for example `/blog/seo-best-practices`, not `/blog/post?id=123`)
- Add a canonical tag to every page, plus Open Graph and Twitter Card tags for social sharing
- Make important content crawlable: prefer SSR, SSG, or hybrid rendering over client-only rendering
- Give images meaningful `alt` text (`alt=""` for decorative images) and set explicit width and height to minimise layout shift
- Add relevant Schema.org JSON-LD (for example Article, Organization, WebSite, BreadcrumbList, FAQPage) and validate it before shipping
- When adding pages, update the sitemap, link to them internally to avoid orphan pages, and use `noindex` for thin, private, or duplicate pages
- Do not use keyword stuffing, hidden text, cloaking, sneaky redirects, or robots.txt rules that block important resources

### Local hosting and testing

- If local hosting is needed, use the project's existing setup
- In this environment, Herd (PHP), Node.js, and Python are available
- If available, check the running application in the GitHub Copilot app's internal browsers at representative viewport sizes
- For visual or layout changes, verify the browsers and viewports above where possible, including mobile, tablet, and desktop widths, light and dark mode if supported, and `prefers-reduced-motion`. If a browser cannot be tested, say so in your summary.
- Use the "Impeccable Design" skill when available and relevant; do not assume it is installed

## Issues and review

- For work that benefits from issue tracking, use a custom canvas to capture and prioritize issues if that feature is available. Then address the prioritized issues and verify the results.
- For client work, restate the acceptance criteria before building, confirm any scope change with the client before implementing it, and leave a short handover note covering setup, required configuration (without secrets), and known limitations.
- Summarize the changes and relevant validation concisely. Call out limitations or unresolved failures clearly.
