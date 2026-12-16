---
name: angular-boilerplate
description: Scaffold an Angular 19–22+ Clean Architecture + Shell Layout, SSR, and SEO project with mandatory colocated *.spec.ts tests, multi-agent IDE bridges (AGENTS.md, CLAUDE.md, Cursor, Copilot), and GitHub Actions CI/CD. Use when initializing a new Angular 19–22+ web app, setting up Angular SSR/SEO boilerplate, or configuring cross-agent Angular project rules.
---
# Angular Boilerplate (Multi-Agent, Angular 19–22+)

Bootstrap Angular 19–22+ web applications with a Clean Architecture + Shell Layout, mandatory Test-Driven Development (`*.spec.ts`), SSR & SEO standards, security rules (`constitution.md`), multi-agent IDE instruction bridges, hardened `.gitignore`, and GitHub Actions CI/CD pipelines.

## Compatibility

Works across Claude Code, Cursor, Roo Code, Windsurf, GitHub Copilot, Gemini CLI / Antigravity, and OpenAI Codex under the Agent Skills specification.

## Reference Templates & Scripts

Bundled files one level deep in this skill directory:

- `references/constitution.md` — Single Source of Truth for Clean Architecture + Shell Layout, TDD, styling, SSR, SEO, and security rules.
- `references/agents-bridge.md` — Pointer template wiring `AGENTS.md`, `CLAUDE.md`, `.cursor/rules/constitution.mdc`, and `.github/copilot-instructions.md` to `constitution.md`.
- `references/gitignore.template` — Hardened `.gitignore` template blocking `.env`, keys, certificates, and local specs.
- `references/env.example` — Non-secret public environment contract template.
- `references/ci-cd.yml` — GitHub Actions CI/CD workflow (`main` push and PR validation with `npm test -- --watch=false`).
- `scripts/install-all-agents.sh` — Offline global installer for macOS / Linux / Git Bash across all supported AI agents.
- `scripts/install-all-agents.ps1` — Offline global installer for Windows PowerShell across all supported AI agents.

## Steps

### 0. Check Companion Skill (`googlechrome/modern-web-guidance`)

Check whether `modern-web-guidance` is already installed in the workspace or user skill directories (`.tessl/`, `.agents/`, `.claude/skills/`, `.cursor/skills/`, `.roo/skills/`, `.codeium/windsurf/skills/`, `.gemini/antigravity/skills/`, `.codex/skills/`, or `.copilot/skills/`):

1. **If present**: Apply its Core Web Vitals, semantic HTML, accessibility, and modern Web API rules alongside `constitution.md`.
2. **If missing**: Ask the user for confirmation before installing it via `npx tessl i github:googlechrome/modern-web-guidance` or `npx skills add googlechrome/modern-web-guidance`, or proceed directly to Step 1 if the user prefers offline setup.

### 1. Gather Project Parameters

Ask the user for the following details if not already provided:

- `<app-name>`: Angular project name in `angular.json` (used for `dist/<app-name>/browser`).
- `<deploy-target>`: Hosting platform behavior applied to `.github/workflows/ci-cd.yml`:
  - `cloudflare-pages`: Keeps unit tests, Angular SSR build, and Cloudflare Pages Wrangler deployment on `main`.
  - `docker-cloud-run`: Keeps unit tests, Angular build, and Docker image build/push + Cloud Run deployment on `main`.
  - `build-only`: Keeps unit tests and `npm run build` validation on PRs and `main`, omitting platform-specific deployment steps.

### 2. Generate Core Boilerplate & Multi-Agent Bridge Files

Read the bundled templates in `references/` and create or update these files at the target repository root:

1. `constitution.md` from `references/constitution.md` (Single Source of Truth).
2. Multi-agent instruction bridges from `references/agents-bridge.md`:
   - `AGENTS.md` (Codex, Roo Code, Windsurf, Gemini/Antigravity, and open-standard agents)
   - `CLAUDE.md` (Claude Code)
   - `.cursor/rules/constitution.mdc` (Cursor, prepended with `alwaysApply: true` frontmatter)
   - `.github/copilot-instructions.md` (GitHub Copilot)
3. `.gitignore` from `references/gitignore.template`.
4. `.env.example` from `references/env.example`.
5. `.github/workflows/ci-cd.yml` from `references/ci-cd.yml` (customize `<app-name>`, `<project-name>`, and `<deploy-target>` steps, keeping `npm test -- --watch=false` active).

### 3. Enforce Core Architectural, TDD, SEO & Security Invariants

Follow all detailed rules in `references/constitution.md`:

- **Architecture & TDD**: Inward-only dependencies (`presentation / shared -> core/service -> data -> core/domain`), mandatory colocated `*.spec.ts` files for every component, service, directive, pipe, and utility, and strict `Red -> Green -> Refactor` execution (`npm test -- --watch=false`).
- **Component & Styling**: Explicit `ViewEncapsulation.None` and `ChangeDetectionStrategy.OnPush`, Signals-first reactivity (`signal()`, `computed()`, `input()`, `output()`), `inject()` DI, separate `.html`/`.scss` files, and root-tag scoped `.scss` rules (no `:host` or `::ng-deep`).
- **SSR & SEO**: Configure `RenderMode.Server` or `RenderMode.Prerender` in `app.routes.server.ts`, manage metadata/canonical/JSON-LD via `SeoService`, use `NgOptimizedImage` (`priority` on LCP hero images), and use `@defer (on viewport; hydrate on viewport)` with `withIncrementalHydration()`.
- **Security**: Never read or log `.env`, `.env.*` (except `.env.example`), `.dev.vars`, `*.pem`, `*.key`, `*.cert`, or `credentials.json`; never store secret keys in `src/environments/`; sanitize dynamic HTML with `DOMPurify` before `[innerHTML]`.

### 4. Guide Manual Secrets & Verification

1. Instruct the user to configure deployment secrets in GitHub (**Settings -> Secrets and variables -> Actions**) and never commit them to the repo.
2. Verify locally with `npm test -- --watch=false` and `npm run build` before pushing to `main`. If tests or the build fail, fix the underlying issue and re-run verification before pushing.

## Gotchas

- **Angular 20–22+ Removed/Deprecated APIs**:
  - Omit redundant `standalone: true` in `@Component`, `@Directive`, and `@Pipe` decorators (standalone is the default).
  - Use built-in `@if`, `@for` (with `track`), and `@switch` control flow only; never use `*ngIf`, `*ngFor`, or `*ngSwitch`.
  - Import `DOCUMENT` from `@angular/core` (never `@angular/common`).
  - Guard browser-only APIs with `afterNextRender()`, `afterEveryRender()`, or `isPlatformBrowser()` (never deprecated `afterRender()`).
  - Prefer `@angular/build:unit-test` (Vitest) over deprecated Karma for new projects.
- **Detached HEAD on Static Hosts**: When deploying to Cloudflare Pages from GitHub Actions, always pass `--branch=main`; otherwise Wrangler treats checkouts as Preview deployments instead of updating Production.
- **Component Style Budgets**: Angular production builds fail if any component `.scss` exceeds `anyComponentStyle` `maximumError` (default `8kB`). Adjust budgets in `angular.json` when rich section styles exceed `8kB`.
- **Required Signal Inputs in Specs**: Set initial values with `fixture.componentRef.setInput(...)` before `fixture.detectChanges()` and provide `provideRouter([])` for components using `RouterLink`.
