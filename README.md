# Angular Boilerplate (Multi-Agent, Angular 19–22+)

[![Angular](https://img.shields.io/badge/Angular-19%20%7C%2020%20%7C%2021%20%7C%2022%2B-dd0031?logo=angular&logoColor=white)](https://angular.dev)
[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-Open%20Standard-111827)](https://agentskills.io)
[![Tessl](https://img.shields.io/badge/Tessl-desta88%2Fangular--boilerplate-2563eb)](https://tessl.io)
[![Companion Skill](https://img.shields.io/badge/Companion-googlechrome%2Fmodern--web--guidance-0f9d58?logo=googlechrome&logoColor=white)](https://github.com/googlechrome/modern-web-guidance)
[![Security](https://img.shields.io/badge/Security-Zero--Trust%20Constitution-dc2626)](#zero-trust-security-guardrails)

A production-ready **Angular 19–22+ (v19, v20, v21, v22+)** scaffolding and governance skill featuring **Clean Architecture + SSR + SEO**, a **Zero-Trust security constitution** (`constitution.md`), **unit testing enabled by default**, built-in companion chaining with Google Chrome's **[`modern-web-guidance`](https://github.com/googlechrome/modern-web-guidance)** skill, and seamless **multi-agent IDE compatibility** (**Claude Code**, **Cursor**, **Roo Code**, **Windsurf**, **GitHub Copilot**, **Gemini CLI / Antigravity**, and **OpenAI Codex**).

---

## Table of Contents

- [Why Use This Skill?](#why-use-this-skill)
- [Built-In Support for `googlechrome/modern-web-guidance`](#built-in-support-for-googlechromemodern-web-guidance)
- [Installation (1 Command)](#installation-1-command)
- [How It Works (Step-by-Step Execution)](#how-it-works-step-by-step-execution)
- [What Gets Generated in Your Project](#what-gets-generated-in-your-project)
- [Clean Architecture & Dependency Rules](#clean-architecture--dependency-rules)
- [Angular 19–22+ & SSR / SEO Standards](#angular-1922--ssr--seo-standards)
- [Zero-Trust Security Guardrails](#zero-trust-security-guardrails)
- [CI/CD Pipeline (GitHub Actions)](#cicd-pipeline-github-actions)
- [Repository Structure](#repository-structure)

---

## Why Use This Skill?

1. **One-Command Setup with Auto-Companion Chaining:** Install only `desta88/angular-boilerplate`. On first invocation, the AI agent automatically checks whether [`googlechrome/modern-web-guidance`](https://github.com/googlechrome/modern-web-guidance) is installed—skipping if present, or installing it automatically if missing.
2. **Stop Repeating Setup & Guardrails:** Codifies folder structures, SSR safety, SEO standards, unit testing rules, and styling conventions once so every AI agent enforces them automatically across projects.
3. **Zero-Trust Protection Against AI Credential Leaks:** Strictly forbids AI agents and developers from reading `.env` or secret files, keeps secret keys out of client-side Angular bundles, enforces centralized `DOMPurify` sanitization for `[innerHTML]`, and isolates SSR state to prevent cross-request data leaks.
4. **True Multi-Agent Consistency Across Teams:** Automatically generates lightweight IDE bridges (`AGENTS.md`, `CLAUDE.md`, `.cursor/rules/constitution.mdc`, `.github/copilot-instructions.md`) pointing to `constitution.md` as the **Single Source of Truth**—ensuring every teammate gets identical behavior regardless of which AI IDE they use.
5. **Angular 22+ Ready by Default:** Enforces modern Angular 19–22+ standards with zero deprecated APIs—standalone-by-default components (no redundant `standalone: true`), built-in `@if` / `@for` / `@switch` control flow (no `*ngIf`/`*ngFor`), `DOCUMENT` imported from `@angular/core`, Signals-first reactivity (`signal()`, `computed()`, `input()`, `output()`), `ChangeDetectionStrategy.OnPush`, `ViewEncapsulation.None` with root-scoped SCSS, `inject()` DI, and `@defer` incremental hydration.
6. **Production-Safe CI/CD & Quality Gates:** Ships with a hardened `.gitignore` and a GitHub Actions workflow that runs unit tests (`npm test -- --watch=false`) and production builds (`npm run build`) only on `main` pushes and PRs—saving CI minutes on feature branches.

---

## Built-In Support for `googlechrome/modern-web-guidance`

This skill natively integrates and chains with Google Chrome's official **[`modern-web-guidance`](https://github.com/googlechrome/modern-web-guidance)** skill so Angular architectural rigor is paired with authoritative Google web platform guidance:

- **Core Web Vitals Optimization (LCP, INP, CLS):** Combines Angular SSR, `NgOptimizedImage` (`priority`), and `@defer (on viewport; hydrate on viewport)` incremental hydration with Chrome's official guidelines for fast Largest Contentful Paint, responsive Interaction to Next Paint, and zero layout shifts.
- **Search Engine Optimization (SEO) & Crawlability:** Pairs Angular's `RenderMode` (`Server` / `Prerender`) and centralized `SeoService` (meta tags, canonical URLs, Open Graph, JSON-LD) with semantic HTML landmarks, single-`<h1>` hierarchy, and crawlable `<a routerLink>` anchors.
- **Baseline & Modern Web Platform APIs:** Guides AI agents toward standardized, browser-native APIs (`IntersectionObserver`, `ResizeObserver`, View Transitions, modern CSS Grid/Subgrid/Container Queries) instead of bloated third-party polyfills.
- **Accessibility (a11y) & Progressive Enhancement:** Enforces semantic roles, ARIA attributes, keyboard focus management, and color-contrast best practices across all generated components.

---

## Installation (1 Command)

### Option 1: Via Tessl CLI (Recommended)
```bash
npx tessl i github:desta88/angular-boilerplate
```

### Option 2: Via Open Agent Skills CLI (`skills.sh`)
```bash
npx skills add desta88/angular-boilerplate
```

### Option 3: Via Offline Multi-Agent Installer Scripts
Clone this repository and run the installer script to register the skill globally across **Claude Code, Cursor, Roo Code, Windsurf, Gemini/Antigravity, OpenAI Codex, and GitHub Copilot**:

- **Windows (PowerShell):**
  ```powershell
  powershell -ExecutionPolicy Bypass -File scripts\install-all-agents.ps1
  ```
- **macOS / Linux / Git Bash:**
  ```bash
  bash scripts/install-all-agents.sh
  ```

---

## How It Works (Step-by-Step Execution)

Once installed, open any Angular 19–22+ project in your AI IDE and ask the agent to *"apply angular-boilerplate standards"* or *"scaffold a new Angular 22 project"*. The agent executes 4 automated steps:

1. **Step 0 — Companion Skill Check:** Checks local/global skill directories for `modern-web-guidance`. If already installed, skips; if missing, installs `googlechrome/modern-web-guidance` automatically.
2. **Step 1 — Project Parameter Gathering:** Confirms `<app-name>` (from `angular.json`) and `<deploy-target>` (`cloudflare-pages`, `docker-cloud-run`, or `build-only`).
3. **Step 2 — Boilerplate & Multi-Agent Bridge Generation:** Writes `constitution.md`, IDE bridge files, hardened `.gitignore`, `.env.example`, and `.github/workflows/ci-cd.yml`.
4. **Step 3 & 4 — Invariant Enforcement & Verification:** Enforces Clean Architecture, Angular 22+ API compliance, SSR/SEO, Zero-Trust security, and verifies the build via `npm test -- --watch=false` and `npm run build`.

---

## What Gets Generated in Your Project

| File / Path | Purpose |
| :--- | :--- |
| `constitution.md` | **Single Source of Truth** containing all Clean Architecture, Angular 19–22+, SSR, SEO, and Zero-Trust security rules. |
| `AGENTS.md` | Instruction bridge for OpenAI Codex, Roo Code, Windsurf, Gemini CLI / Antigravity, and open-standard agents. |
| `CLAUDE.md` | Instruction bridge for Claude Code. |
| `.cursor/rules/constitution.mdc` | Always-applied Cursor rule (`alwaysApply: true`) pointing to `constitution.md`. |
| `.github/copilot-instructions.md` | Repository-wide instruction bridge for GitHub Copilot. |
| `.gitignore` | Hardened ignore rules blocking `.env`, `.env.*` (except `.env.example`), `.dev.vars`, `.wrangler/`, `*.pem`, `*.key`, `*.cert`, `credentials.json`, and `specs/local/`. |
| `.env.example` | Safe placeholder contract for non-secret public configuration (`PUBLIC_API_BASE_URL`). |
| `.github/workflows/ci-cd.yml` | GitHub Actions pipeline running unit tests (`npm test -- --watch=false`) and production builds on `main` pushes and PRs. |

---

## Clean Architecture & Dependency Rules

All generated and refactored code follows strict inward-only dependencies:

```text
presentation / shared  ──▶  core/service  ──▶  data  ──▶  core/domain
```

```text
src/app/
├── core/
│   ├── domain/          # Pure TypeScript entities & interfaces (*.domain.ts) — zero Angular imports
│   └── service/         # Signal-based state, HTTP use cases, SeoService, ThemeService, UiModalService
├── data/
│   ├── constant/        # Static configuration & navigation constants (*.constant.ts)
│   ├── mock/            # Typed mock datasets for development & TDD (*.mock.ts)
│   └── model/           # Raw API response DTOs (*.model.ts)
├── presentation/
│   ├── ui/              # Stateless UI atoms/molecules (icon, modal, toast)
│   ├── theme/           # Global app shell (layout, header, footer) wrapping <router-outlet />
│   └── pages/           # Feature route groups (landing/, component/, service/)
└── shared/
    └── components/      # Cross-cutting smart widgets & modal contents
```

---

## Angular 19–22+ & SSR / SEO Standards

- **Standalone by Default:** No redundant `standalone: true` in `@Component`, `@Directive`, or `@Pipe` decorators.
- **Built-In Control Flow Only (Angular 22+ Compliant):** Uses `@if`, `@for` (with `track`), and `@switch`—legacy `*ngIf`, `*ngFor`, and `*ngSwitch` directives are forbidden.
- **Angular 22+ Core Imports & Lifecycle Hooks:** Imports `DOCUMENT` strictly from `@angular/core` (never `@angular/common`) and uses `afterNextRender()` / `afterEveryRender()` (never deprecated `afterRender()`).
- **Explicit Change Detection & Encapsulation:** Every `@Component` configures `changeDetection: ChangeDetectionStrategy.OnPush` and `encapsulation: ViewEncapsulation.None`.
- **Signals-First State:** Uses `signal()`, `computed()`, `input()`, `output()`, and `effect()` alongside `inject()` DI (no constructor parameter injection), ready for Zoneless change detection.
- **Strict Root-Scoped SCSS:** Component stylesheets wrap 100% of rules inside the exact component tag selector (e.g., `app-hero-section { ... }`)—`:host` and `::ng-deep` are forbidden.
- **Colocated Unit Tests:** Every component and service includes a colocated `*.spec.ts` file executed via modern `@angular/build:unit-test` (Vitest) / `npm test -- --watch=false` (no deprecated Karma setup).
- **Crawlable SSR & SEO:** Configures `RenderMode.Server` or `RenderMode.Prerender` in `app.routes.server.ts`, sets `<title>`, meta descriptions, Open Graph, canonical URLs, and JSON-LD via `SeoService`, and optimizes LCP/CLS with `NgOptimizedImage` (`priority`) and `@defer (on viewport; hydrate on viewport)`.

---

## Zero-Trust Security Guardrails

1. **No Secret File Access:** AI agents and scripts are strictly prohibited from reading or printing `.env`, `.env.*` (except `.env.example`), `.dev.vars`, `*.pem`, `*.key`, `*.cert`, or `credentials.json`, and from running `printenv`, `env`, or `cat .env`.
2. **Client-Side Boundary:** Zero secret API keys, admin tokens, or database credentials in `src/environments/` or client bundles; external authenticated requests must go through a backend proxy (e.g., Cloudflare Workers / API Gateway).
3. **Centralized XSS Sanitization:** Dynamic HTML/Markdown bound to `[innerHTML]` must be sanitized through a centralized `DOMPurify` allowlist service; `javascript:` / `data:` URLs are blocked and external links require `rel="noopener noreferrer"`.
4. **SSR State Isolation:** No mutable user-specific module-level variables outside Angular DI (preventing cross-request state pollution), and all browser APIs (`window`, `document`, `localStorage`) are guarded with `isPlatformBrowser()` or `afterNextRender()`.

---

## CI/CD Pipeline (GitHub Actions)

- **Branch & PR Hygiene:** Feature branches do **not** trigger CI builds. Pull requests targeting `main` run validation (`npm ci`, `npm test -- --watch=false`, `npm run build`) without deploying.
- **Production Deployment:** Pushes/merges to `main` execute tests, build, and deployment (`if: github.event_name != 'pull_request'`).
- **Secret Management:** Store deployment tokens (`CLOUDFLARE_API_TOKEN`, `CLOUDFLARE_ACCOUNT_ID`, etc.) exclusively in **GitHub Repository -> Settings -> Secrets and variables -> Actions**.

---

## Repository Structure

```text
.
├── README.md
├── SKILL.md
├── references/
│   ├── constitution.md
│   ├── agents-bridge.md
│   ├── gitignore.template
│   ├── env.example
│   └── ci-cd.yml
└── scripts/
    ├── install-all-agents.sh
    └── install-all-agents.ps1
```
