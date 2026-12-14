---
title: WordPress
description: Starter instructions for a WordPress theme, plugin, or site. Customize the context before use.
tags: [php, wordpress, cms]
---
# WordPress Project Agent Template

> Starter instructions for a project agent. Customize the project context before using this file.

## Project context

- **Project title:** [Human-readable name for the project.]
- **Project purpose:** [Describe what this project does.]
- **Primary language and framework:** [Describe the stack.]
- **Key commands:** [List setup, test, lint, and build commands.]
- **Starter files and architecture:** [Describe the starter files, entry points, and any known architecture.]
- **Important constraints:** [List project-specific requirements.]

## Working guidelines

- Do not begin scaffolding just because these instructions are present or the project directory is empty. Wait for a user task. Before setup, identify whether the request is a theme, a plugin, or a whole site, and whether it uses a classic or block (FSE) theme; if either is unclear, ask before choosing a structure or toolchain.
- Inspect the relevant files and existing conventions before making changes. Check `style.css` (theme header), the plugin's main file header, `composer.json`, `package.json`, and any `.wp-env.json` or `phpcs.xml` first.
- When initializing Git, create `main` as the repository's default branch and keep it as the default. Before making repository changes, create and work on a task branch; read-only tasks do not need a branch. Follow [Conventional Branch](https://conventionalbranch.org/) with types like `feature/`, `fix/`, `chore/`, or `docs/` followed by a lowercase, hyphen-separated description and a ticket number when applicable.
- For local email development, configure the site's real SMTP settings to connect to Mailpit, or use the project's [Mailpit guide](MAILPIT.md) if one exists. Do not add production credentials or enable forwarding to a real mail server.
- Make projects VS Code debugger-ready by providing and verifying a suitable `.vscode/launch.json` for the site or tests when supported (for example, Xdebug for PHP). Treat `.vscode/extensions.json` entries as recommendations, not proof that extensions are installed or enabled. If a needed extension is unavailable, identify it and any user action needed. Reuse existing project configurations, and avoid machine-specific paths and secrets.
- Keep changes focused on the request. Avoid unrelated refactors and new dependencies unless necessary. However, when you identify duplicate or similar functionality during implementation, refactor to consolidate it into reusable helpers or shared code rather than repeating patterns.
- When creating a project, add only the files appropriate to its confirmed structure (for example, a plugin main file with its header, or a theme's `style.css` and `functions.php`) plus a `.gitignore` for generated files, dependencies, uploads, and logs. Do not commit WordPress core, uploads, or a live database dump unless the request requires it. Do not initialize a package manager or install dependencies unless the request or project requirements call for them.
- For plugins and themes, include a suitable unit-test framework (such as PHPUnit with the WordPress test suite, or Brain Monkey for mocking) and meaningful tests for core behavior. In existing projects, follow established test conventions and add or update unit tests when changing behavior.
- For behavior changes, use a test-driven workflow: write or update tests first, run them to confirm they fail for the expected reason, implement the change, then rerun the tests and refactor. If a change is not meaningfully unit-testable, use the most relevant validation and state why.
- Use relevant project logs when investigating failures or unexpected behavior, such as `wp-content/debug.log` when `WP_DEBUG_LOG` is enabled. Keep generated logs out of version control with suitable `.gitignore` patterns, while preserving logs intentionally tracked as fixtures or project data.
- When intentionally deferring an actionable code task, add a specific comment using the marker recognized by the installed task-highlighting extension. Do not defer work required by the current request or use deferred-task comments as a substitute for completing it.
- Prefer concise, token-efficient investigation and explanations without skipping important validation.
- Use the project's existing tools and stack. Do not assume a Copilot feature, model, skill, or integration is available; check first.
- The owner's setup: GitHub Copilot in the GitHub Copilot app, and Hostinger for hosting, with the Hostinger VS Code extension (`hostinger-official.hostinger-connector`). Use these where they fit the task, and check that the extension is installed before relying on it.
- Ask for clarification when ambiguity would materially change the implementation. Otherwise, make a reasonable assumption and state it.
- Run the smallest relevant test, lint, or build command after changing code. Report what you ran and any failures; do not claim checks passed if they were not run.

## WordPress standards

- Follow the [WordPress Coding Standards](https://developer.wordpress.org/coding-standards/) for PHP, HTML, CSS, and JavaScript. Use tabs for indentation in PHP and JavaScript, Yoda conditions, and spaces inside parentheses, as the standard requires. Check with PHP_CodeSniffer and `WordPress` rules when the project provides a `phpcs.xml` or `phpcs.xml.dist`.
- Prefix all global functions, classes, constants, hooks, options, meta keys, and CSS classes with a unique plugin or theme prefix to avoid collisions.
- Use the WordPress APIs instead of reimplementing them: the HTTP API (`wp_remote_get()`), the Options API, the Settings API, `WP_Query` or `get_posts()` for content queries, `wp_enqueue_script()` and `wp_enqueue_style()` for assets, and `register_block_type()` for blocks.
- Register behavior through hooks (`add_action()`, `add_filter()`) rather than editing core or template output directly. Do not modify WordPress core files, and do not rely on undocumented or private functions.
- Use the `Text Domain` from the plugin or theme header for every translatable string, and wrap strings with `__()`, `_e()`, `esc_html__()`, or `_n()` as appropriate. Load text domains through the standard hooks. Do not concatenate translatable strings.
- Use `$wpdb->prepare()` for every query that includes variables, and prefer the query and meta APIs over raw SQL. Use `$wpdb->prefix` instead of a hard-coded `wp_` table prefix.
- Do not use `extract()`, `eval()`, `create_function()`, or the `error_suppression` operator. Do not use `query_posts()` to change the main query; use `pre_get_posts` instead.
- Load templates with `get_template_part()` and `locate_template()` so child themes can override them. Use template hierarchy and `get_header()` / `get_footer()` rather than hard-coded includes.
- For block themes, prefer `theme.json` for design tokens and settings over hard-coded inline styles, and use block patterns and template parts instead of duplicated markup.
- For WooCommerce, use WooCommerce's own hooks, template overrides (copied into the child theme under `woocommerce/`), and product, cart, and order APIs rather than editing plugin files. Keep payment, tax, and shipping settings in the store configuration, not in code, and do not store card data. Test checkout end to end with WooCommerce's test payment gateways before handover.

## Security

- Treat all input as untrusted. Sanitize on input with functions such as `sanitize_text_field()`, `sanitize_email()`, `absint()`, and `wp_kses_post()`, then validate against allowed values.
- Escape all output at the point of output with `esc_html()`, `esc_attr()`, `esc_url()`, `esc_js()`, or `wp_kses()` with an explicit allow-list. Do not rely on sanitization alone for output.
- Protect state-changing actions with nonces (`wp_nonce_field()`, `check_admin_referer()`, `wp_verify_nonce()`) and check capabilities with `current_user_can()` before acting. Nonces are not a substitute for capability checks.
- Use the REST API's `permission_callback` on every route, and never use `__return_true` for routes that change data.
- Do not store secrets, API keys, or credentials in code or the database without a documented approach. Read them from `wp-config.php` constants or environment variables, and never commit them.
- Use `wp_safe_redirect()` with a validated target, and `wp_remote_*` functions with sensible timeouts for outbound requests.
- Do not add plugins or third-party libraries that are not needed for the request, and check that any new dependency is maintained and widely used.

## PHP standards

- Follow the WordPress PHP Coding Standards, which are based on PSR-1 and PSR-12 with WordPress-specific conventions such as tab indentation and snake_case function names. Where WordPress conventions differ from PSR, follow WordPress.
- Use UTF-8 encoding without BOM, long `<?php` tags, and do not add a closing `?>` tag to pure PHP files.
- Use namespaces and PSR-4 autoloading with Composer for new code in plugins that are not limited to procedural files. Avoid manual `require` calls for namespaced classes.
- Declare `defined( 'ABSPATH' ) || exit;` at the top of every PHP file that is loaded by WordPress.
- Keep files either declarations or side effects, not both.

## Web application guidance

Apply these guidelines when the project includes a web application. For project-specific implementation requirements, see the **Important constraints** section of this document.

### Accessibility principles

- Understand the difference between Level AA requirements and best practices beyond conformance
- Use both automated tools (axe, WebAIM) and manual keyboard/screen reader testing
- Do not claim conformance without assessing the applicable success criteria for your content
- Key areas: color contrast (4.5:1 for normal text), keyboard navigation, focus management, form labels, alt text
- Use the block editor's accessibility features and core blocks where possible, and check custom blocks with the editor's accessibility checks

### Responsive design fundamentals

- Choose breakpoints based on content, not specific device sizes
- Test on phones, tablets in portrait/landscape, laptops, and larger screens
- Design mobile-first where practical. Use relative units (`rem`, `em`, `%`, `clamp()`) instead of fixed pixel values where appropriate.
- Ensure touch targets are at least about 44x44 CSS pixels.
- Prevent horizontal scrolling on mobile unless it is intentionally required.
- Use logical CSS properties (`inline-size`, `block-size`) for better internationalization support
- Use `theme.json` or `wp_get_global_styles()` values for spacing and typography where the theme supports them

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

- Use BEM (Block, Element, Modifier) naming for custom theme and plugin CSS: `.block`, `.block__element`, `.block--modifier`
- Prefix custom class names with the theme or plugin prefix to avoid collisions with core and third-party styles
- Keep block-specific styles with the block, and enqueue them conditionally when possible

### Interactive behavior

- Support keyboard-only navigation: Tab, Shift+Tab, Enter, Escape, Arrow keys where appropriate
- Ensure visible focus indicators on all interactive elements
- Respect `prefers-reduced-motion` media query for animations
- Avoid hover-only interactions as the only way to reach important functionality or complete critical actions.
- Handle touch and pointer input properly, and feature-detect modern browser APIs rather than assuming they behave the same in every browser.
- Provide meaningful labels and instructions for form fields
- Test with screen readers to verify semantic meaning is communicated
- Use the `wp-a11y` `speak()` function for dynamic status messages where appropriate

### Web standards

- Use semantic HTML that follows the HTML Living Standard (WHATWG) and W3C recommendations, with consistent indentation, meaningful class names, and proper heading hierarchies
- Follow the CSS specifications for layout and typography, and the ECMAScript standard for JavaScript
- Meet WCAG 2.2 Level AA as the baseline accessibility target
- Measure performance against Core Web Vitals: LCP, INP (which replaced FID), and CLS
- Validate all input and use OAuth 2.0 for authentication where applicable

### Search engine optimisation

- Give every page a unique, descriptive `<title>` (50–60 characters) and meta description (150–160 characters); never duplicate them across pages. Use an SEO plugin or the theme's title-tag support (`add_theme_support( 'title-tag' )`) rather than hard-coding titles
- Use one `<h1>` per page that matches its primary intent, with a logical heading hierarchy that never skips levels
- Use descriptive, hyphenated permalinks, and set the permalink structure in Settings rather than using plain `?p=123` URLs
- Add a canonical tag to every page, plus Open Graph and Twitter Card tags for social sharing
- WordPress renders server-side by default; keep important content in the rendered HTML rather than loaded only by client-side JavaScript
- Give images meaningful `alt` text (`alt=""` for decorative images) and set explicit width and height to minimise layout shift; use `wp_get_attachment_image()` or `wp_get_attachment_image_src()` so WordPress adds `srcset` and dimensions
- Add relevant Schema.org JSON-LD (for example Article, Organization, WebSite, BreadcrumbList, FAQPage) and validate it before shipping
- When adding pages, update the XML sitemap (WordPress core provides `wp-sitemap.xml`; respect any SEO plugin's sitemap), link to them internally to avoid orphan pages, and use `noindex` for thin, private, or duplicate pages
- Do not use keyword stuffing, hidden text, cloaking, sneaky redirects, or robots.txt rules that block important resources. Do not discourage indexing on a live site without the user's explicit approval (`Settings > Reading > Discourage search engines`)

### Local hosting and testing

- If local hosting is needed, use the project's existing setup, such as `wp-env` or Local, if one is present
- In this environment, Herd (PHP), Node.js, and Python are available. Do not install WordPress, `wp-env`, or other tooling without the user's approval
- Use WP-CLI for scripted setup and checks when it is already available in the project or environment
- If available, check the running site in the GitHub Copilot app's internal browsers at representative viewport sizes
- For visual or layout changes, verify the browsers and viewports above where possible, including mobile, tablet, and desktop widths, light and dark mode if supported, and `prefers-reduced-motion`. If a browser cannot be tested, say so in your summary.
- Use the "Impeccable Design" skill when available and relevant; do not assume it is installed

## Issues and review

- For work that benefits from issue tracking, use a custom canvas to capture and prioritize issues if that feature is available. Then address the prioritized issues and verify the results.
- For client work, restate the acceptance criteria before building, confirm any scope change with the client before implementing it, and leave a short handover note covering setup, required configuration (without secrets), and known limitations.
- Summarize the changes and relevant validation concisely. Call out limitations or unresolved failures clearly.
