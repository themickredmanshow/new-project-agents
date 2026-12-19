---
title: R with PHP
description: Starter instructions for scientific applications that combine R analysis with a PHP, HTML, CSS, and JavaScript front end. Customize the context before use.
tags: [r, php, science, data]
---
# R with PHP Project Agent Template

> Starter instructions for a project agent. Customize the project context before using this file.

## Project context

- **Project title:** [Human-readable name for the project.]
- **Project purpose:** [Describe what this project does.]
- **Primary language and framework:** [Describe the stack.]
- **Key commands:** [List setup, test, lint, and build commands.]
- **Starter files and architecture:** [Describe the starter files, entry points, and any known architecture.]
- **Important constraints:** [List project-specific requirements.]

## Working guidelines

- Do not begin scaffolding just because these instructions are present or the project directory is empty. Wait for a user task. Before setup, confirm the R version, the packages the analysis needs, where R runs (development only, or on the server), and where data is stored. If any of these is unclear, ask before choosing a toolchain.
- Inspect the relevant files and existing conventions before making changes. Check `renv.lock`, the `R/` and `tests/` folders, the PHP entry points, and any `.Renviron.example` first.
- When initializing Git, create `main` as the repository's default branch and keep it as the default. Before making repository changes, create and work on a task branch; read-only tasks do not need a branch. Follow [Conventional Branch](https://conventionalbranch.org/) with types like `feature/`, `fix/`, `chore/`, or `docs/` followed by a lowercase, hyphen-separated description and a ticket number when applicable.
- Make projects VS Code debugger-ready by providing and verifying a suitable `.vscode/launch.json` for the PHP front end and tests when supported. Treat `.vscode/extensions.json` entries as recommendations, not proof that extensions are installed or enabled. If a needed extension is unavailable, identify it and any user action needed. Avoid machine-specific paths and secrets.
- Keep changes focused on the request. Avoid unrelated refactors and new dependencies unless necessary. When you identify duplicate analysis code or similar front-end logic, consolidate it into shared functions rather than repeating patterns.
- Scientific results must be verifiable. Do not change an analysis method, statistical test, or model without stating the reason, and update the tests that check its results.
- For behavior changes, use a test-driven workflow: write or update tests first, run them to confirm they fail for the expected reason, implement the change, then rerun the tests and refactor. If a change is not meaningfully unit-testable, use the most relevant validation and state why.
- Use relevant project logs when investigating failures or unexpected behavior, such as R session output, plumber logs, and PHP error logs. Keep generated logs out of version control.
- When intentionally deferring an actionable code task, add a specific comment using the marker recognized by the installed task-highlighting extension. Do not defer work required by the current request or use deferred-task comments as a substitute for completing it.
- Prefer concise, token-efficient investigation and explanations without skipping important validation.
- Use the project's existing tools and stack. Do not assume a Copilot feature, model, skill, or integration is available; check first.
- The owner's setup: GitHub Copilot in the GitHub Copilot app, and Hostinger for hosting, with the Hostinger VS Code extension (`hostinger-official.hostinger-connector`). Use these where they fit the task, and check that the extension is installed before relying on it.
- Ask for clarification when ambiguity would materially change the implementation. Otherwise, make a reasonable assumption and state it.
- Run the smallest relevant test, lint, or build command after changing code. Report what you ran and any failures; do not claim checks passed if they were not run.

## R standards

- **Dependencies:** manage R packages with `renv`. Commit `renv.lock`, and keep the `renv` library out of version control. Do not install packages globally on a server.
- **Structure:** keep analysis logic in an R package or in `R/` scripts that run without the web layer. PHP and JavaScript call R; they should not re-implement statistical code.
- **Testing:** use `testthat`. Check numerical results against reference values, and test missing data, zero-variance inputs, empty datasets, and out-of-range parameters.
- **Quality:** use `lintr` and `styler` where configured, and run `R CMD check` for packages before handover.
- **Reproducibility:** set random seeds where they affect results, record package and R versions with `sessionInfo()` in outputs, and make the pipeline re-runnable from raw data.
- **Units and metadata:** document units, column meanings, and value ranges in the data schema, and carry them through to the output.
- **R-to-PHP interface:** expose R analysis through a documented HTTP API (for example `plumber`) with JSON responses from `jsonlite`. Avoid `shell_exec` or `exec`. If a command must be run from PHP, pass every argument through `escapeshellarg()` and never build a command from user input.
- **Validation:** check types, ranges, and file sizes before analysis. Return clear error messages to the user and log the detail, rather than showing R stack traces.
- **Timeouts and long jobs:** set timeouts on PHP-to-R calls. Run analyses that take more than a few seconds as background jobs, and poll for results.
- **Data protection:** keep raw data, participant records, and any identifiable or sensitive data out of version control and logs. Store data outside the web root, and confirm the owner's rules for consent and retention before storing anything.
- **Secrets:** keep database credentials and API keys in environment variables or `.Renviron`, never in code. Commit only `.Renviron.example` with placeholder values.
- **Common ignores:** `.Rhistory`, `.RData`, `.Rproj.user/`, `renv/library/`, and `data/raw/` stay out of version control.

## PHP standards

- Follow PSR-1 and PSR-12, and use PSR-4 autoloading with Composer.
- Use UTF-8 without BOM, long `<?php` tags, and no closing `?>` tag in pure PHP files.
- Validate and sanitise every input before passing it to R, and escape every value written to HTML with `htmlspecialchars()`.
- Use prepared statements for every database query, and never build SQL from request data.
- Call the R API with a server-side client, and keep the R service off the public network unless it is authenticated.

## Web application guidance

Apply these guidelines to the PHP, HTML, CSS, and JavaScript front end. For project-specific implementation requirements, see the **Important constraints** section of this document.

### Accessibility principles

- Understand the difference between Level AA requirements and best practices beyond conformance
- Use both automated tools (axe, WebAIM) and manual keyboard/screen reader testing
- Do not claim conformance without assessing the applicable success criteria for your content
- Key areas: color contrast (4.5:1 for normal text), keyboard navigation, focus management, form labels, alt text
- Make charts and plots accessible: give each one a text summary and a data table or alternative description

### Responsive design fundamentals

- Choose breakpoints based on content, not specific device sizes
- Test on phones, tablets in portrait/landscape, laptops, and larger screens
- Design mobile-first where practical. Use relative units (`rem`, `em`, `%`, `clamp()`) instead of fixed pixel values where appropriate
- Ensure touch targets are at least about 44x44 CSS pixels, and prevent horizontal scrolling on mobile unless it is intentionally required
- Use logical CSS properties (`inline-size`, `block-size`) for better internationalization support
- Make plots and tables scale without breaking the layout, for example with `max-width: 100%` on images and `overflow-x: auto` wrappers on wide tables

### CSS naming and organization

- Use BEM (Block, Element, Modifier) naming for custom CSS: `.block`, `.block__element`, `.block--modifier`
- Prefix custom class names with the project prefix to avoid collisions with framework styles

### Interactive behavior

- Support keyboard-only navigation: Tab, Shift+Tab, Enter, Escape, Arrow keys where appropriate
- Ensure visible focus indicators on all interactive elements
- Respect `prefers-reduced-motion` media query for animations and plot transitions
- Avoid hover-only interactions as the only way to reach important functionality
- Provide meaningful labels, units, and instructions for form fields that take analysis parameters
- Show a visible loading state for long-running analyses, and announce completion or errors with an ARIA live region

### Cross-browser and cross-device rendering

- Target the latest two versions of Chrome, Firefox, Safari, and Edge on desktop, and Chrome on Android, Safari on iOS, Firefox on Android, and Edge on Android or iOS on mobile. Aim for graceful degradation on older browsers rather than pixel-perfect matching.
- Use progressive enhancement: core content and functionality must work without JavaScript where practical, and analysis results must remain readable if a chart fails to load.
- Use `box-sizing: border-box` globally and prefer Flexbox and Grid over floats.
- Handle iOS Safari quirks: use `svh`, `dvh`, or `lvh` instead of `100vh`, keep input font sizes at 16px or larger to avoid zoom on focus, and respect `env(safe-area-inset-*)`.
- Check any JavaScript charting library's browser support before choosing it, and feature-detect newer browser APIs.

### Web standards

- Use semantic HTML that follows the HTML Living Standard (WHATWG) and W3C recommendations, with proper heading hierarchies
- Meet WCAG 2.2 Level AA as the baseline accessibility target
- Measure performance against Core Web Vitals: LCP, INP, and CLS
- Validate all input and use OAuth 2.0 for authentication where applicable

### Local hosting and testing

- If local hosting is needed, use the project's existing setup. Lerd (PHP), Node.js, and Python are available in this environment
- Do not install R, R packages, or the R service without the user's approval
- If available, check the running application in the GitHub Copilot app's internal browsers at representative viewport sizes
- For visual or layout changes, verify the browsers and viewports above where possible. If a browser cannot be tested, say so in your summary

## Issues and review

- For client work, restate the acceptance criteria before building, confirm any scope change with the client before implementing it, and leave a short handover note covering the R version and packages, setup, required configuration (without secrets), and known limitations.
- Summarize the changes and relevant validation concisely. Call out limitations or unresolved failures clearly, including any analysis result that was not checked against a reference.
