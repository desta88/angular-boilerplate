---
name: angular-boilerplate
description: Scaffold a production-ready Angular 19–22+ (v19, v20, v21, v22+) Clean Architecture + Shell Layout, SSR, and SEO project with mandatory TDD (*.spec.ts), Zero-Trust security constitution, multi-agent IDE bridges (AGENTS.md, CLAUDE.md, Cursor, Copilot, Roo, Gemini, Codex), automatic companion skill setup (googlechrome/modern-web-guidance), secret protection, and CI/CD. Use when starting a new Angular 19–22+ web app, generating project boilerplate, or enforcing cross-agent TDD, security, SEO, and architecture rules.
---
# Angular Boilerplate (Multi-Agent, Angular 19–22+)

Bootstrap modern Angular 19–22+ (v19, v20, v21, v22+) web applications with a standardized Clean Architecture + Shell Layout, mandatory Test-Driven Development (`*.spec.ts`), SSR & SEO rules, Zero-Trust security (`constitution.md`), multi-agent IDE instruction bridges, hardened `.gitignore`, and GitHub Actions CI/CD pipelines.

## Compatibility

This skill follows the open **Agent Skills** specification and is vendor-agnostic across Claude Code, Cursor, Roo Code, Windsurf, GitHub Copilot, Gemini CLI / Antigravity, and OpenAI Codex.

## When to Use

- Starting a new Angular 19–22+ project and needing a standard Clean Architecture + Shell Layout, TDD, SEO, and security constitution.
- Setting up automated GitHub Actions CI/CD deployment (`main` branch and PR validation) with mandatory unit tests for Cloudflare Pages, Docker/Cloud Run, or custom hosting.
- Hardening an existing Angular 19–22+ repository against AI agent credential leaks, untested code, XSS, SEO misconfigurations, deprecated Angular APIs, and SSR state pollution across all team IDEs.

## Reference Templates

Bundled reference templates are located in `references/` relative to this skill directory:

- `references/constitution.md` — Full Angular 19–22+ Clean Architecture + Shell Layout, TDD, styling, SSR, SEO, and Zero-Trust security constitution (Single Source of Truth).
- `references/agents-bridge.md` — Lightweight pointer content used to wire `AGENTS.md`, `CLAUDE.md`, `.cursor/rules/constitution.mdc`, and `.github/copilot-instructions.md` to `constitution.md`.
- `references/gitignore.template` — Hardened `.gitignore` blocking `.env`, keys, certificates, and local specs.
- `references/env.example` — Non-secret public environment contract.
- `references/ci-cd.yml` — GitHub Actions CI/CD workflow (`main` push and PR validation with `npm test -- --watch=false` enabled by default).

## Steps

### 0. Ensure Companion Skill (`googlechrome/modern-web-guidance`)

Before scaffolding or auditing, check whether `modern-web-guidance` is already installed in the workspace or user skill directories (e.g., `.tessl/`, `.agents/`, `.claude/skills/`, `.cursor/skills/`, `.roo/skills/`, `.codeium/windsurf/skills/`, `.gemini/antigravity/skills/`, `.codex/skills/`, or `.copilot/skills/`):

1. **If `modern-web-guidance` already exists**: Skip installation and proceed directly to Step 1.
2. **If `modern-web-guidance` is missing**: Automatically install it once so Core Web Vitals, semantic HTML, accessibility, and modern Web API guidance are available alongside Angular SSR rules:
   - If `.tessl/` exists in the workspace (or Tessl CLI was used), run:
     `npx tessl i github:googlechrome/modern-web-guidance`
   - Otherwise, run:
     `npx skills add googlechrome/modern-web-guidance -y`
   - If the terminal is offline or `npx` fails, log a non-blocking warning and continue to Step 1 without failing the task.

### 1. Gather Project Parameters

Ask the user for the following details if not already provided:

- `<app-name>`: Angular project name in `angular.json` (used for `dist/<app-name>/browser`).
- `<deploy-target>`: Hosting platform (`cloudflare-pages`, `docker-cloud-run`, or `build-only` for custom/manual deployment).

### 2. Generate Core Boilerplate & Multi-Agent Bridge Files

Read the bundled templates in `references/` and create or update these files at the target repository root:

1. `constitution.md` from `references/constitution.md` (Single Source of Truth).
2. Multi-agent instruction bridges from `references/agents-bridge.md` so every AI IDE automatically enforces `constitution.md`:
   - `AGENTS.md` (for Codex, Roo Code, Windsurf, Gemini/Antigravity, and open-standard agents)
   - `CLAUDE.md` (for Claude Code)
   - `.cursor/rules/constitution.mdc` (for Cursor, prepended with `alwaysApply: true` frontmatter)
   - `.github/copilot-instructions.md` (for GitHub Copilot)
3. `.gitignore` from `references/gitignore.template`.
4. `.env.example` from `references/env.example`.
5. `.github/workflows/ci-cd.yml` from `references/ci-cd.yml` (customize `<app-name>` and `<project-name>`, keeping `npm test -- --watch=false` active in CI/CD).

### 3. Enforce Core Architectural, TDD, Angular 22+, SEO & Security Invariants

- **Clean Architecture + Shell Layout Dependency Rule**: Inward-only dependencies (`presentation / shared -> core/service -> data -> core/domain`). Keep `core/domain` pure TypeScript and `data` free of Angular/services. Keep `presentation/ui` for stateless UI components, `presentation/theme` for the global app shell, and `presentation/pages` for route feature groups.
- **Mandatory TDD Workflow (`Red -> Green -> Refactor`) & `*.spec.ts` Rule**: Every component, service, directive, pipe, and utility MUST have a colocated `*.spec.ts` unit test file. Always write or update the failing `*.spec.ts` test first (Red) before writing implementation code (Green), then refactor cleanly while keeping `npm test -- --watch=false` passing.
- **Angular 19–22+ Component & Template Standards**: Standalone by default (omit redundant `standalone: true`), built-in `@if` / `@for` (with `track`) / `@switch` control flow only (never `*ngIf` / `*ngFor` / `*ngSwitch`), `DOCUMENT` imported from `@angular/core` (never `@angular/common`), explicit `ViewEncapsulation.None` and `ChangeDetectionStrategy.OnPush`, Signals-first reactivity (`signal()`, `computed()`, `input()`, `output()`), `inject()` DI, and root-tag scoped `.scss` files (no `:host` or `::ng-deep`).
- **SSR, SEO & Core Web Vitals**: Configure `RenderMode.Server` or `RenderMode.Prerender` for indexable routes in `app.routes.server.ts`, manage `<title>`, meta description, Open Graph, canonical `<link rel="canonical">`, and JSON-LD structured data via `SeoService`, use `NgOptimizedImage` with `priority` on LCP hero images, guard browser APIs with `afterNextRender()` / `afterEveryRender()` or `isPlatformBrowser()` (never deprecated `afterRender()`), and apply `@defer (on viewport; hydrate on viewport)` with `withIncrementalHydration()` for below-the-fold content. Apply `modern-web-guidance` rules when building or auditing web pages.
- **Zero-Trust Security**: Never read or log `.env`, `.env.*` (except `.env.example`), `.dev.vars`, `*.pem`, `*.key`, `*.cert`, or `credentials.json`. Never store secret keys in `src/environments/`. Sanitize dynamic Markdown/AI output with `DOMPurify` before binding to `[innerHTML]`.

### 4. Guide Manual Secrets & Verification

1. Instruct the user to configure deployment secrets in GitHub (**Settings -> Secrets and variables -> Actions**) and never commit them to the repo.
2. Verify locally with `npm test -- --watch=false` and `npm run build` before pushing to `main`.

## Gotchas

- **Mandatory `*.spec.ts` Files**: Never create or modify a component, service, directive, pipe, or helper without a colocated `*.spec.ts` test file verified by `npm test -- --watch=false`.
- **Angular 20–22 Removed/Deprecated APIs**: Never import `DOCUMENT` from `@angular/common` (must be `@angular/core`), never use `*ngIf`/`*ngFor`/`*ngSwitch` (use `@if`/`@for`/`@switch`), never use `afterRender()` (use `afterNextRender()` or `afterEveryRender()`), and prefer `@angular/build:unit-test` (Vitest) over deprecated Karma for new projects.
- **Angular 19–22+ Standalone Default**: Standalone is the default in Angular 19+; omit redundant `standalone: true` in `@Component` decorators while keeping explicit `changeDetection: ChangeDetectionStrategy.OnPush` and `encapsulation: ViewEncapsulation.None`.
- **Detached HEAD on Static Hosts**: When deploying to Cloudflare Pages from GitHub Actions, always pass `--branch=main`; otherwise Wrangler treats checkouts as Preview deployments instead of updating Production.
- **Component Style Budgets**: Angular production builds fail if any component `.scss` exceeds `anyComponentStyle` `maximumError` (default `8kB`). Adjust budgets in `angular.json` when rich section styles exceed `8kB`.
- **Required Signal Inputs in Specs**: Set initial values with `fixture.componentRef.setInput(...)` before `fixture.detectChanges()` and provide `provideRouter([])` for components using `RouterLink`.
