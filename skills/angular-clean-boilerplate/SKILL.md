---
name: angular-clean-boilerplate
description: Scaffold a production-ready Angular 19+ (v19, v20, v21+) Clean Architecture and SSR project with Zero-Trust security constitution, multi-agent IDE bridges (AGENTS.md, CLAUDE.md, Cursor, Copilot, Roo, Gemini, Codex), secret protection, and CI/CD with unit tests enabled by default. Use when starting a new Angular 19+ web app, generating project boilerplate, or enforcing cross-agent security and architecture rules.
---
# Angular Clean Boilerplate (Multi-Agent, Angular 19+)

Bootstrap modern Angular 19+ (v19, v20, v21+) web applications with a standardized Clean Architecture layout, SSR safety rules, Zero-Trust security (`constitution.md`), multi-agent IDE instruction bridges, hardened `.gitignore`, and GitHub Actions CI/CD pipelines with unit tests enabled by default.

## Compatibility

This skill follows the open **Agent Skills** specification and is vendor-agnostic. Execute all steps using standard file read/write operations and terminal commands available in your current environment (Claude Code, Cursor, Roo Code, Windsurf, GitHub Copilot, Gemini CLI / Antigravity, or OpenAI Codex).

## When to Use

- Starting a new Angular 19+ project and needing a standard Clean Architecture and security constitution.
- Setting up automated GitHub Actions CI/CD deployment (`main` branch and PR validation) with unit tests enabled for Cloudflare Pages, Docker/Cloud Run, or custom hosting.
- Hardening an existing Angular 19+ repository against AI agent credential leaks, XSS, and SSR state pollution across all team IDEs.

## Reference Templates

Bundled reference templates are located in `references/` relative to this skill directory:

- `references/constitution.md` — Full Angular 19+ Clean Architecture, styling, SSR, and Zero-Trust security constitution (Single Source of Truth).
- `references/agents-bridge.md` — Lightweight pointer content used to wire `AGENTS.md`, `CLAUDE.md`, `.cursor/rules/constitution.mdc`, and `.github/copilot-instructions.md` to `constitution.md`.
- `references/gitignore.template` — Hardened `.gitignore` blocking `.env`, keys, certificates, and local specs.
- `references/env.example` — Non-secret public environment contract.
- `references/ci-cd.yml` — GitHub Actions CI/CD workflow (`main` push and PR validation with `npm test -- --watch=false` enabled by default).

## Steps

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

### 3. Enforce Core Architectural & Security Invariants

- **Clean Architecture Dependency Rule**: Inward-only dependencies (`presentation / shared -> core/service -> data -> core/domain`). Keep `core/domain` pure TypeScript and `data` free of Angular/services.
- **Angular 19+ Component Standards**: Standalone by default (omit redundant `standalone: true`), explicit `ViewEncapsulation.None` and `ChangeDetectionStrategy.OnPush`, Signals-first reactivity (`signal()`, `computed()`, `input()`, `output()`), `inject()` DI, colocated `*.spec.ts` unit tests, and root-tag scoped `.scss` files (no `:host` or `::ng-deep`).
- **SSR & Browser Portability**: Configure `RenderMode` in `app.routes.server.ts`, use `@defer (on viewport; hydrate on viewport)` with `withIncrementalHydration()`, and guard browser APIs with `afterNextRender()` or `isPlatformBrowser()`.
- **Zero-Trust Security**: Never read or log `.env`, `.env.*` (except `.env.example`), `.dev.vars`, `*.pem`, `*.key`, `*.cert`, or `credentials.json`. Never store secret keys in `src/environments/`. Sanitize dynamic Markdown/AI output with `DOMPurify` before binding to `[innerHTML]`.

### 4. Guide Manual Secrets & Verification

1. Instruct the user to configure deployment secrets in GitHub (**Settings -> Secrets and variables -> Actions**) and never commit them to the repo.
2. Verify locally with `npm test -- --watch=false` and `npm run build` before pushing to `main`.

## Gotchas

- **Angular 19+ Standalone Default**: Standalone is the default in Angular 19+; omit redundant `standalone: true` in `@Component` decorators while keeping explicit `changeDetection: ChangeDetectionStrategy.OnPush` and `encapsulation: ViewEncapsulation.None`.
- **Detached HEAD on Static Hosts**: When deploying to Cloudflare Pages from GitHub Actions, always pass `--branch=main`; otherwise Wrangler treats checkouts as Preview deployments instead of updating Production.
- **Component Style Budgets**: Angular production builds fail if any component `.scss` exceeds `anyComponentStyle` `maximumError` (default `8kB`). Adjust budgets in `angular.json` when rich section styles exceed `8kB`.
- **Required Signal Inputs in Specs**: Set initial values with `fixture.componentRef.setInput(...)` before `fixture.detectChanges()` and provide `provideRouter([])` for components using `RouterLink`.
