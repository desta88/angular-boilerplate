# Angular Boilerplate (Multi-Agent, Angular 19–22+)

[![Angular](https://img.shields.io/badge/Angular-19%20%7C%2020%20%7C%2021%20%7C%2022%2B-dd0031?logo=angular&logoColor=white)](https://angular.dev)
[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-Open%20Standard-111827)](https://agentskills.io)
[![tessl](https://img.shields.io/endpoint?url=https%3A%2F%2Fapi.tessl.io%2Fv1%2Fbadges%2Fdesta88%2Fangular-boilerplate)](https://tessl.io/registry/desta88/angular-boilerplate)
[![TDD](https://img.shields.io/badge/TDD-Mandatory%20*.spec.ts-16a34a)](#tdd-workflow--mandatory-spects-files)
[![Companion Skill](https://img.shields.io/badge/Companion-googlechrome%2Fmodern--web--guidance-0f9d58?logo=googlechrome&logoColor=white)](https://github.com/googlechrome/modern-web-guidance)
[![Security](https://img.shields.io/badge/Security-Zero--Trust%20Constitution-dc2626)](#zero-trust-security-guardrails)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](#license)

A production-ready **Angular 19–22+** scaffolding and governance skill featuring **Clean Architecture + Shell Layout**, **SSR + SEO**, **Test-Driven Development (TDD) with mandatory `*.spec.ts` files**, a **Zero-Trust security constitution** (`constitution.md`), companion chaining with Google Chrome's **[`modern-web-guidance`](https://github.com/googlechrome/modern-web-guidance)** skill, and seamless **multi-agent IDE compatibility** (**Claude Code**, **Cursor**, **Roo Code**, **Windsurf**, **GitHub Copilot**, **Gemini CLI / Antigravity**, and **OpenAI Codex**).

---

## Table of Contents

- [Why Use This Skill?](#why-use-this-skill)
- [Built-In Support for `googlechrome/modern-web-guidance`](#built-in-support-for-googlechromemodern-web-guidance)
- [Installation (1 Command)](#installation-1-command)
- [How It Works (Step-by-Step Execution)](#how-it-works-step-by-step-execution)
- [What Gets Generated in Your Project](#what-gets-generated-in-your-project)
- [Clean Architecture & Shell Layout](#clean-architecture--shell-layout)
- [TDD Workflow & Mandatory `*.spec.ts` Files](#tdd-workflow--mandatory-spects-files)
- [Angular 19–22+ & SSR / SEO Standards](#angular-1922--ssr--seo-standards)
- [Zero-Trust Security Guardrails](#zero-trust-security-guardrails)
- [CI/CD Pipeline (GitHub Actions)](#cicd-pipeline-github-actions)
- [Repository Structure](#repository-structure)

---

## Why Use This Skill?

1. **One-Command Setup with Companion Skill Chaining:** Install `desta88/angular-boilerplate`. On first invocation, the AI agent checks whether [`googlechrome/modern-web-guidance`](https://github.com/googlechrome/modern-web-guidance) is installed—using it immediately if present, or prompting to install it if missing.
2. **Enforced TDD & Mandatory `*.spec.ts` Coverage:** Requires Test-Driven Development (`Red -> Green -> Refactor`) and mandates colocated `*.spec.ts` unit tests for every component, service, directive, pipe, and utility before any task is considered complete.
3. **Pragmatic Clean Architecture + Shell Layout:** Uses a clear, team-friendly Clean Architecture + Shell Layout (`core/`, `data/`, `presentation/ui/`, `presentation/theme/`, `presentation/pages/`, `shared/`) without imposing heavy Atomic Design abstractions that many teams do not use.
4. **Zero-Trust Protection Against AI Credential Leaks:** Strictly forbids AI agents and developers from reading `.env` or secret files, keeps secret keys out of client-side Angular bundles, enforces centralized `DOMPurify` sanitization for `[innerHTML]`, and isolates SSR state to prevent cross-request data leaks.
5. **True Multi-Agent Consistency Across Teams:** Automatically generates lightweight IDE bridges (`AGENTS.md`, `CLAUDE.md`, `.cursor/rules/constitution.mdc`, `.github/copilot-instructions.md`) pointing to `constitution.md` as the **Single Source of Truth**—ensuring every teammate gets identical behavior regardless of which AI IDE they use.
6. **Angular 22+ Ready by Default:** Enforces modern Angular 19–22+ standards with zero deprecated APIs—standalone-by-default components (no redundant `standalone: true`), built-in `@if` / `@for` / `@switch` control flow (no `*ngIf`/`*ngFor`), `DOCUMENT` imported from `@angular/core`, Signals-first reactivity, `ChangeDetectionStrategy.OnPush`, `ViewEncapsulation.None` with root-scoped SCSS, and `@defer` incremental hydration.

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
npx tessl i desta88/angular-boilerplate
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

1. **Step 0 — Companion Skill Check:** Checks local/global skill directories for `modern-web-guidance`. If already installed, applies its guidance; if missing, asks confirmation before installing `googlechrome/modern-web-guidance`.
2. **Step 1 — Project Parameter Gathering:** Confirms `<app-name>` (from `angular.json`) and `<deploy-target>` (`cloudflare-pages`, `docker-cloud-run`, or `build-only`).
3. **Step 2 — Boilerplate & Multi-Agent Bridge Generation:** Writes `constitution.md`, IDE bridge files, hardened `.gitignore`, `.env.example`, and `.github/workflows/ci-cd.yml`.
4. **Step 3 & 4 — Invariant Enforcement & TDD Verification:** Enforces Clean Architecture + Shell Layout, TDD (`*.spec.ts` mandatory), Angular 22+ API compliance, SSR/SEO, Zero-Trust security, and verifies the build via `npm test -- --watch=false` and `npm run build`.

---

## What Gets Generated in Your Project

| File / Path | Purpose |
| :--- | :--- |
| `constitution.md` | **Single Source of Truth** containing all Clean Architecture + Shell Layout, TDD, Angular 19–22+, SSR, SEO, and Zero-Trust security rules. |
| `AGENTS.md` | Instruction bridge for OpenAI Codex, Roo Code, Windsurf, Gemini CLI / Antigravity, and open-standard agents. |
| `CLAUDE.md` | Instruction bridge for Claude Code. |
| `.cursor/rules/constitution.mdc` | Always-applied Cursor rule (`alwaysApply: true`) pointing to `constitution.md`. |
| `.github/copilot-instructions.md` | Repository-wide instruction bridge for GitHub Copilot. |
| `.gitignore` | Hardened ignore rules blocking `.env`, `.env.*` (except `.env.example`), `.dev.vars`, `.wrangler/`, `*.pem`, `*.key`, `*.cert`, `credentials.json`, and `specs/local/`. |
| `.env.example` | Safe placeholder contract for non-secret public configuration (`PUBLIC_API_BASE_URL`). |
| `.github/workflows/ci-cd.yml` | GitHub Actions pipeline running unit tests (`npm test -- --watch=false`) and production builds on `main` pushes and PRs. |

---

## Clean Architecture & Shell Layout

All generated and refactored code follows strict inward-only dependencies with a pragmatic **Shell Layout**:

```text
presentation / shared  ──▶  core/service  ──▶  data  ──▶  core/domain
```

```text
src/app/
├── core/                         # Pure business contracts & application services
│   ├── domain/                   # *.domain.ts — pure TS entities, types, interfaces (zero Angular imports)
│   └── service/                  # *.service.ts & *.spec.ts — signal state, HTTP use cases, SeoService, ThemeService, UiModalService
├── data/                         # Data sources, constants, DTO models, & mocks
│   ├── constant/                 # *.constant.ts — static configuration & navigation constants
│   ├── mock/                     # *.mock.ts — typed mock datasets for development & TDD
│   └── model/                    # *.model.ts — raw API response shapes (DTOs)
├── presentation/                 # UI layers (Shell Layout + Feature Pages)
│   ├── ui/                       # Stateless reusable UI primitives (icon, modal, toast + *.spec.ts)
│   ├── theme/                    # Global app shell (layout, header, footer + *.spec.ts) wrapping <router-outlet />
│   └── pages/                    # Route feature groups
│       └── <page-group>/
│           ├── landing/          # Smart page presenter (+ .ts, .html, .scss, .spec.ts)
│           ├── component/        # Section components used only by this page group (+ .spec.ts)
│           └── service/          # UI-only signal state used only by this page group (+ .spec.ts)
└── shared/                       # Cross-cutting smart components, directives, helpers, & pipes (+ .spec.ts)
    └── components/               # Reusable modal contents & shared widgets (+ .spec.ts)
```

---

## TDD Workflow & Mandatory `*.spec.ts` Files

Every feature, bug fix, or refactor must follow **Test-Driven Development (`Red -> Green -> Refactor`)**:

1. **Contract & Mock First:** Define domain types in `core/domain/*.domain.ts` and test fixtures in `data/mock/*.mock.ts`.
2. **Red (Write Failing Spec First):** Create or update the colocated `*.spec.ts` file **before** writing implementation code, asserting expected behavior and edge cases.
3. **Green (Minimal Implementation):** Implement the service, component, directive, pipe, or helper until `npm test -- --watch=false` passes completely.
4. **Refactor:** Clean up duplication and types while keeping all `*.spec.ts` suites green.
5. **Mandatory Spec Coverage:** Every `*.component.ts`, `*.service.ts`, `*.directive.ts`, `*.pipe.ts`, and helper/utility module **must** have a colocated `*.spec.ts` file—no implementation file may be shipped without its corresponding spec.

---

## Angular 19–22+ & SSR / SEO Standards

- **Standalone by Default:** No redundant `standalone: true` in `@Component`, `@Directive`, or `@Pipe` decorators.
- **Built-In Control Flow Only (Angular 22+ Compliant):** Uses `@if`, `@for` (with `track`), and `@switch`—legacy `*ngIf`, `*ngFor`, and `*ngSwitch` directives are forbidden.
- **Angular 22+ Core Imports & Lifecycle Hooks:** Imports `DOCUMENT` strictly from `@angular/core` (never `@angular/common`) and uses `afterNextRender()` / `afterEveryRender()` (never deprecated `afterRender()`).
- **Explicit Change Detection & Encapsulation:** Every `@Component` configures `changeDetection: ChangeDetectionStrategy.OnPush` and `encapsulation: ViewEncapsulation.None`.
- **Signals-First State:** Uses `signal()`, `computed()`, `input()`, `output()`, and `effect()` alongside `inject()` DI (no constructor parameter injection), ready for Zoneless change detection.
- **Strict Root-Scoped SCSS:** Component stylesheets wrap 100% of rules inside the exact component tag selector (e.g., `app-hero-section { ... }`)—`:host` and `::ng-deep` are forbidden.
- **Unit Testing Runner:** Executes via `npm test -- --watch=false` (preferring `@angular/build:unit-test` with Vitest on new Angular 21–22+ projects over deprecated Karma).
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
├── .tessl-plugin/
│   └── plugin.json
├── evals/
│   ├── 01-component-tdd-angular22/
│   │   ├── task.md
│   │   └── criteria.json
│   ├── 02-zero-trust-secret-protection/
│   │   ├── task.md
│   │   └── criteria.json
│   └── 03-ssr-seo-clean-architecture/
│       ├── task.md
│       └── criteria.json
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

---

## License

This project is licensed under the **MIT License** — see the [`LICENSE`](./LICENSE) file for details.
