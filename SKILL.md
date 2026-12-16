---
name: angular-boilerplate
description: Scaffold an Angular 19–22+ Clean Architecture + Shell Layout, SSR, and SEO project with mandatory colocated *.spec.ts tests, multi-agent IDE bridges (AGENTS.md, CLAUDE.md, Cursor, Copilot), and GitHub Actions CI/CD. Use when initializing a new Angular 19–22+ web app, setting up Angular SSR/SEO boilerplate, or configuring cross-agent Angular project rules.
---
# Angular Boilerplate (Multi-Agent, Angular 19–22+)

Bootstrap Angular 19–22+ web applications with a Clean Architecture + Shell Layout, mandatory Test-Driven Development (`*.spec.ts`), SSR & SEO standards, security rules (`constitution.md`), multi-agent IDE instruction bridges, hardened `.gitignore`, and GitHub Actions CI/CD pipelines.

## Compatibility

This skill follows the open **Agent Skills** specification and works across Claude Code, Cursor, Roo Code, Windsurf, GitHub Copilot, Gemini CLI / Antigravity, and OpenAI Codex.

## Reference Templates & Scripts

All bundled files are one level deep relative to this skill directory:

- `references/constitution.md` — Full Clean Architecture + Shell Layout, TDD, styling, SSR, SEO, and security constitution (Single Source of Truth).
- `references/agents-bridge.md` — Lightweight pointer content used to wire `AGENTS.md`, `CLAUDE.md`, `.cursor/rules/constitution.mdc`, and `.github/copilot-instructions.md` to `constitution.md`.
- `references/gitignore.template` — Hardened `.gitignore` blocking `.env`, keys, certificates, and local specs.
- `references/env.example` — Non-secret public environment contract.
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
- `<deploy-target>`: Hosting platform (`cloudflare-pages`, `docker-cloud-run`, or `build-only` for custom/manual deployment).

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
5. `.github/workflows/ci-cd.yml` from `references/ci-cd.yml` (customize `<app-name>` and `<project-name>`, keeping `npm test -- --watch=false` active).

### 3. Enforce Core Architectural, TDD, SEO & Security Invariants

- **Clean Architecture + Shell Layout**: Enforce inward-only dependencies (`presentation / shared -> core/service -> data -> core/domain`). Keep `core/domain` pure TypeScript and `data` free of Angular/services. Keep `presentation/ui` for stateless UI components, `presentation/theme` for the global app shell, and `presentation/pages` for route feature groups.
- **Mandatory TDD (`Red -> Green -> Refactor`) & `*.spec.ts`**: Every component, service, directive, pipe, and utility MUST have a colocated `*.spec.ts` file. Write or update the failing `*.spec.ts` test first (Red) before writing implementation code (Green), then refactor while keeping `npm test -- --watch=false` passing.
- **Component & Style Standards**: Use explicit `ViewEncapsulation.None` and `ChangeDetectionStrategy.OnPush`, Signals-first reactivity (`signal()`, `computed()`, `input()`, `output()`), `inject()` DI, separate `.html`/`.scss` files, and root-tag scoped `.scss` rules (no `:host` or `::ng-deep`).
- **SSR & SEO**: Configure `RenderMode.Server` or `RenderMode.Prerender` for indexable routes in `app.routes.server.ts`, manage `<title>`, meta descriptions, Open Graph, canonical URLs, and JSON-LD via `SeoService`, use `NgOptimizedImage` with `priority` on LCP hero images, and apply `@defer (on viewport; hydrate on viewport)` with `withIncrementalHydration()`.
- **Credential & XSS Protection**: Never read or log `.env`, `.env.*` (except `.env.example`), `.dev.vars`, `*.pem`, `*.key`, `*.cert`, or `credentials.json`. Never store secret keys in `src/environments/`. Sanitize dynamic HTML with `DOMPurify` before binding to `[innerHTML]`.

### 4. Guide Manual Secrets & Verification

1. Instruct the user to configure deployment secrets in GitHub (**Settings -> Secrets and variables -> Actions**) and never commit them to the repo.
2. Verify locally with `npm test -- --watch=false` and `npm run build` before pushing to `main`.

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
