---
title: Laravel
description: Starter instructions for a Laravel project. Customize the context before use.
tags: [php, laravel, backend]
---
# Laravel Project Agent Template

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
- Ask for clarification when ambiguity would materially change the implementation. Otherwise, make a reasonable assumption and state it.
- Run the smallest relevant test, lint, or build command after changing code. Report what you ran and any failures; do not claim checks passed if they were not run.

## PHP standards

- Follow PSR-1: UTF-8 encoding without BOM, long `<?php` tags, PascalCase class names, camelCase method names, UPPER_SNAKE_CASE constants, and files that contain either declarations or side effects, not both.
- Follow PSR-12: 4-space indentation (no tabs), a 120-character soft line limit, opening braces on the same line as class and method declarations, lowercase reserved keywords, and no closing `?>` tag in pure PHP files.
- Follow PSR-4 autoloading with Composer, mapping namespace prefixes to directories instead of using manual `require` calls.
- Where applicable, use the PSR-3 (logger), PSR-7 (HTTP message), PSR-11 (container), and PSR-16 (simple cache) interfaces.
- Do not add new code in PSR-2 style; it is deprecated in favor of PSR-12.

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
- Use logical CSS properties (`inline-size`, `block-size`) for better internationalization support

### CSS naming and organization

- For HTML/CSS projects, use BEM (Block, Element, Modifier) naming: `.block`, `.block__element`, `.block--modifier`
- BEM keeps styles organized, prevents naming conflicts, and makes relationships clear
- Example: `.card`, `.card__header`, `.card__body`, `.card--featured`, `.card--disabled`

### Interactive behavior

- Support keyboard-only navigation: Tab, Shift+Tab, Enter, Escape, Arrow keys where appropriate
- Ensure visible focus indicators on all interactive elements
- Respect `prefers-reduced-motion` media query for animations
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
- Use the "Impeccable Design" skill when available and relevant; do not assume it is installed

## Issues and review

- For work that benefits from issue tracking, use a custom canvas to capture and prioritize issues if that feature is available. Then address the prioritized issues and verify the results.
- Summarize the changes and relevant validation concisely. Call out limitations or unresolved failures clearly.
