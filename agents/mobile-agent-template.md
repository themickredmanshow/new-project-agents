---
title: Mobile app
description: Starter instructions for a cross-platform mobile app in Flutter or React Native. Customize the context before use.
tags: [mobile, flutter, react-native]
---
# Mobile App Project Agent Template

> Starter instructions for a project agent. Customize the project context before using this file.

## Project context

- **Project title:** [Human-readable name for the project.]
- **Project purpose:** [Describe what this project does.]
- **Primary language and framework:** [Describe the stack.]
- **Key commands:** [List setup, test, lint, and build commands.]
- **Starter files and architecture:** [Describe the starter files, entry points, and any known architecture.]
- **Important constraints:** [List project-specific requirements.]

## Working guidelines

- Do not begin scaffolding just because these instructions are present or the project directory is empty. Wait for a user task. Before setup, confirm the framework (Flutter or React Native), the target platforms (iOS, Android, or both), and whether the app is new or existing. If any of these is unclear, ask before choosing a toolchain.
- Do not switch frameworks, or mix Flutter and React Native in one project, without the owner's approval.
- Inspect the relevant files and existing conventions before making changes. Check `pubspec.yaml` or `package.json`, the native folders (`ios/`, `android/`), and any flavor or environment configuration first.
- When initializing Git, create `main` as the repository's default branch and keep it as the default. Before making repository changes, create and work on a task branch; read-only tasks do not need a branch. Follow [Conventional Branch](https://conventionalbranch.org/) with types like `feature/`, `fix/`, `chore/`, or `docs/` followed by a lowercase, hyphen-separated description and a ticket number when applicable.
- Make projects VS Code debugger-ready by providing and verifying a suitable `.vscode/launch.json` for the app on a simulator or emulator when supported. Treat `.vscode/extensions.json` entries as recommendations, not proof that extensions are installed or enabled. If a needed extension is unavailable, identify it and any user action needed. Avoid machine-specific paths and secrets.
- Keep changes focused on the request. Avoid unrelated refactors and new dependencies unless necessary. However, when you identify duplicate or similar functionality during implementation, refactor to consolidate it into reusable helpers or shared code rather than repeating patterns.
- When creating a project, add only the manifest and configuration files appropriate to the confirmed framework and a `.gitignore` covering build output, signing files, local environment files, and dependencies. Do not install SDKs, simulators, or native toolchains without the user's approval.
- Include a suitable unit-test framework and meaningful tests for core logic (state, validation, API clients). Add widget or component tests for critical flows such as sign-in, ordering, and checkout. In existing projects, follow established test conventions.
- For behavior changes, use a test-driven workflow: write or update tests first, run them to confirm they fail for the expected reason, implement the change, then rerun the tests and refactor. If a change is not meaningfully unit-testable, use the most relevant validation and state why.
- Use relevant project logs when investigating failures or unexpected behavior, such as device logs and crash reports. Keep generated logs out of version control.
- When intentionally deferring an actionable code task, add a specific comment using the marker recognized by the installed task-highlighting extension. Do not defer work required by the current request or use deferred-task comments as a substitute for completing it.
- Prefer concise, token-efficient investigation and explanations without skipping important validation.
- Use the project's existing tools and stack. Do not assume a Copilot feature, model, skill, or integration is available; check first.
- Ask for clarification when ambiguity would materially change the implementation. Otherwise, make a reasonable assumption and state it.
- Run the smallest relevant test, analyze, or build command after changing code. Report what you ran and any failures; do not claim checks passed if they were not run.

## Mobile standards

- **Environments:** define development, staging, and production flavors (Flutter flavors or React Native build variants) with separate app IDs or bundle identifiers, names, and icons where needed. Load configuration from environment files that are not committed, and commit only example files with placeholder values.
- **Signing:** never commit keystores, provisioning profiles, certificates, or private keys. Document how the owner obtains and stores them, and reference them through local or CI secret storage.
- **Secrets and keys:** keep API keys and push-notification server keys out of the app bundle where possible. Treat any key that ships in the app as public.
- **Permissions:** request camera, location, photo, contacts, and notification permissions only when the feature needs them, explain why, and handle denial gracefully with a path to continue.
- **Push notifications:** request notification permission at a sensible moment, not at first launch, and handle a denied permission without breaking the app.
- **Payments:** before choosing a payment method, confirm the product type (physical goods, digital goods, subscriptions, or services) and follow each store's current payment rules. Confirm the approach with the client and check the current store guidelines.
- **Networking:** set timeouts on API calls, handle offline and error states with clear user messages, and retry only idempotent requests.
- **Accessibility:** support dynamic text sizes, screen readers (VoiceOver and TalkBack), sufficient contrast, and touch targets of at least about 44x44 points on iOS and 48x48 dp on Android.
- **Device testing:** test on at least one recent and one older iOS device or simulator, and one recent and one older Android device or emulator, in portrait and landscape where the app supports both. Check small and large screens, safe areas, and keyboard overlap.
- **Store submission:** prepare App Store Connect and Google Play Console requirements, including privacy disclosures (Apple privacy manifest and nutrition labels, Google Play Data safety), test-account instructions for reviewers, and the required screenshots for each device size.
- **Verification:** check current Apple and Google developer documentation for SDK versions, store policies, and required metadata before relying on them, because they change.

## Issues and review

- For client work, restate the acceptance criteria before building, confirm any scope change with the client before implementing it, and leave a short handover note covering setup, required configuration (without secrets), build and release steps, and which store accounts the client must own.
- Summarize the changes and relevant validation concisely. Call out limitations or unresolved failures clearly, including any device or store test that was not run.
