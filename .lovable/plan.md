# Pantheon Protocol: web migration and native Android coexistence

## Goal and approval boundary

Migrate the existing web application to TanStack Start, then add an Expo/React Native Android app beside it in this project. Preserve existing web functionality, URLs, accounts, user data, integrations, and visual identity. Reuse Lovable Cloud and platform-independent business logic.

No application changes or migration have started. This is a source-based plan, not a fresh certification of the published app.

Approval of this plan is followed by the platform’s separate framework-upgrade approval. Complete and verify the web migration first; add Android in the following message once TanStack Start is in place.

An in-place migration necessarily replaces or removes obsolete framework entry files and changes dependencies. It cannot leave every source file untouched. Preserve functionality and data through inventories, backups, tests, and a reversible migration checkpoint rather than promising zero replacement or zero risk.

## Current architecture confirmed by inspection

| Area | Current implementation | Migration requirement |
| --- | --- | --- |
| Framework | React 18, Vite 5, React Router 6, Tailwind 3; TypeScript strict mode off | Address React 19, Tailwind 4, stricter types, and server rendering |
| Routes | `/`, `/auth`, `/acquire`, `/acquire/brief`, `/acquire/admin`, catch-all | Preserve URLs, pages, navigation, and not-found behavior |
| Dashboard | Nine tabs inside `/`: Chat, Academy, Classroom, Studio, News, Games, Voice, Profile, Settings | Preserve existing feature behavior, not replacement placeholder pages |
| Providers | Query, router, auth, theme, demo tour, acquisition, tooltips | Preserve dependencies, ordering, and theme coverage for toasters |
| Accounts | Lovable Cloud email/password sign-in, session restoration, profiles, avatar uploads | Keep existing identities, ownership, permissions, and storage |
| Server code | Seven function entrypoints: chat, verification, image generation, SDXL, LoRA, web search, news | Classify actual callers and runtime requirements before moving handlers |
| Local content | Acquisition package edits and neon settings use browser storage | Preserve keys and exports; browser-local content will not automatically sync to Android |
| Offline web | Service worker, manifest, cached assets/API responses, browser WASM Qwen model | Existing worker assumes `/index.html`; requires deliberate cache cutover |
| Android | Capacitor dependencies/config pointing at a hosted website; no Expo, mobile, or Android app directory found | Add a true native app separately, not a website wrapper |
| Tests | No test script or test/spec source files found in the inspected listings | Establish focused web regression and native coverage |

The route configuration has no explicit protected-route wrapper around its pages. Preserve actual authentication behavior rather than assuming every page is protected. The roadmap still lists the selected classroom/role security task as open; this plan does not claim it is closed or include unrelated remediation.

## Proposed architecture

```text
One Pantheon Protocol project
|
+-- Root web app: TanStack Start + existing web screens
|   +-- Server business services
|   +-- Stable authenticated mobile API operations
|
+-- expo/: separate React Native app
|   +-- Native screens, navigation, session/file adapters
|   +-- Generated typed API client
|
+-- Shared pure TypeScript: personas, schemas, domain rules
|
+-- Existing Lovable Cloud: same accounts, data, storage,
    permissions, and retained deployed functions during cutover
```

Keep web at the root and native in the generated app folder, preferably `expo/`, with separate dependencies, configuration, and tests. Exclude native code from web compilation and prevent duplicate React.

Independent app builds do not mean independent backend deployments: the mobile API publishes with the TanStack web server. Installed Android builds need backward-compatible API contracts.

## Implementation steps

### 1. Establish preservation baselines

- After approval, run the required existing-web production build gate. If it fails, stop before migration and report the baseline issue.
- Inventory routes, providers, auth wrappers, feature calls, themes, and exports. Retain a version-control checkpoint and migration source backups.
- Export the acquisition package through its current export control before migration.
- Record Cloud schema, policies, storage, and row counts with authorized read-only queries; do not replace the backend or export private records.
- Check signed-out/in workflows; write tests create and clean up only their own disposable records.

### 2. Migrate the web framework

- Follow the supported TanStack migration and its separate upgrade approval.
- Translate current URLs into file routes while retaining existing page components and router-call compatibility where appropriate.
- Preserve provider dependencies and every actual auth wrapper with its original props and ordering.
- Port titles, metadata, favicon, fonts, era themes, holographic styling, animations, and neon intensity.
- Address React/Tailwind compatibility and stricter typing without removing product features or masking errors wholesale.

### 3. Resolve browser and offline compatibility

- Guard browser-only PWA, acquisition storage, jsPDF, and offline inference initialization during server rendering.
- Use deterministic server/client initial state; restore saved data after hydration without overwriting acquisition edits with default values.
- Keep code execution, downloads, and browser inference in platform-specific modules.
- Apply the supported service-worker cutover. The current worker assumes the old SPA shell, so the framework migration may temporarily make the web online-only; disclose this explicitly.
- Restore web offline behavior as a separate stabilization task after conversion. Cache appropriate public assets, not authenticated API responses, and test returning-user updates.
- Do not claim browser WASM inference automatically works in React Native; native offline AI needs separate feasibility and device testing.

### 4. Preserve and adapt backend services

- Classify all seven handlers after checking implementations, callers, streaming, dependencies, secrets, and live schedules.
- Move confirmed internal-only handlers into server services/routes as appropriate. Keep externally called, scheduled, or runtime-specific endpoints where required.
- Retain existing deployed Cloud functions through publish and stabilization; do not delete them during migration.
- Preserve request/response semantics, AI configuration, chat streaming, image results, verification metrics, and LoRA job behavior.
- Keep secrets server-side. New mobile operations validate input and authenticate callers before private data access or AI spending.
- Do not change unrelated security findings or represent incomplete features as completed by migration.

### 5. Verify the migrated web before Android

- Pass production build/type checks, route/auth-wrapper preservation checks, server-rendering smoke checks, and browser regression tests.
- Test all routes, sign-in/out, session restoration, profiles, and dashboard tabs.
- Compare chat/history, verification/PDF, Studio/jobs/uploads, Classroom, Academy, Demo Mode, and acquisition export/import with the baseline.
- Confirm relevant data counts, ownership, and policies are unchanged except disposable test records.
- List any checks blocked by credentials, credits, or device access; never label those verified.
- Finish required migration metadata/completion gates. Keep the published site unchanged until explicit publishing approval.

### 6. Add Expo after the verified migration

- In the following approved message, scaffold native Android with the supported workflow.
- Recreate Pantheon with native controls, touch-friendly layouts, safe areas, back/keyboard handling, and reduced animation.
- Build account/session screens first, then Chat/personas/history, verification results, Academy/progress, Classroom, Studio/gallery, Profile, and Settings.
- Initially keep acquisition owner editing and Code Canvas on the web; provide access to their web destinations rather than claiming DOM-based tools are native.
- Port suitable games and tour interactions separately. Clearly mark remaining native work; never substitute simulated data silently.

### 7. Connect shared accounts, data, and rules

- Use the existing Cloud authentication provider with the supported native binding. Web and phone use the same account identities but separate sessions.
- Use stable schema-validated `/api/public/` operations and the generated Android client, not direct database calls or server-function IDs.
- Share pure types, persona definitions, schemas, and domain rules; keep DOM controls, device adapters, and server secrets separate.
- Add native file selection/uploads, report sharing/downloads, and session persistence. Durable user records remain in Cloud.
- Preserve installed-build API compatibility. Refetch on focus, foreground, and writes by default; add live subscriptions only when needed and supported.

### 8. Independent testing and Android delivery

- Run independent web/native checks plus shared-rule, authorization, and compatibility tests.
- Check native startup, sign-in/restoration, back navigation, keyboard, uploads, connectivity errors, AI-credit errors, and core workflows in a native build.
- Prepare an Android test artifact through supported device builds; confirm signing/build availability and inspect the result before claiming an APK exists.
- List physical-device checks still needed; previews do not certify a real phone.
- Publishing APIs also publishes web changes and needs approval; Google Play submission is separate.

## Main risks

The highest risks are framework file replacement, authentication/provider regressions, server-rendering failures, Tailwind visual changes, stale offline caches, browser-local acquisition edits, shared live Cloud changes, and installed Android API compatibility. The steps above pair these risks with backups, preservation inventories, targeted tests, careful cache cutover, exports, no destructive data changes, and stable API contracts. Native offline AI, voice, Tor, and DOM tools require separate feasibility checks; web availability does not establish native support.

## Acceptance criteria

1. Existing web URLs, identity, authentication behavior, and baseline features survive; any pending offline restoration is disclosed.
2. The same Cloud accounts, owned records, storage, and permissions remain in use; no destructive data migration occurs.
3. Web and native apps coexist with separate build/test paths.
4. Android uses native screens and authenticated shared services, not a hosted-website wrapper.
5. Testing artifacts are reported only after successful builds, with remaining device checks identified.
6. No publishing, store submission, or unrelated security remediation occurs without appropriate approval.
