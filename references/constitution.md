# Project Constitution (Angular 19–22+ Clean Architecture + Shell Layout + TDD + SSR + SEO + Zero-Trust)

Project-specific rules that apply to every change across Angular 19–22+ (v19, v20, v21, v22+) codebases. These rules are absolute.

## Architecture (Clean Architecture + Shell Layout)

### Structure

```
src/app/
├── core/                         # Pure business contracts & application services
│   ├── domain/                   # *.domain.ts — pure TS entities, types, interfaces
│   └── service/                  # *.service.ts & *.spec.ts — state (signals), use cases, SeoService, ThemeService, UiModalService, UiToastService
├── data/                         # Data sources, constants, DTO models, & mocks
│   ├── constant/                 # *.constant.ts — static configuration & navigation constants
│   ├── mock/                     # *.mock.ts — mock datasets for development & TDD
│   └── model/                    # *.model.ts — raw API response shapes (DTOs)
├── presentation/                 # All UI layers (Shell Layout + Feature Pages)
│   ├── ui/                       # Stateless UI components (icon, modal, toast + *.spec.ts)
│   ├── theme/                    # Global app shell (layout, header, footer + *.spec.ts) wrapping <router-outlet />
│   └── pages/                    # Route feature groups
│       └── <page-group>/
│           ├── landing/          # Smart page presenter component (+ .ts, .html, .scss, .spec.ts)
│           ├── component/        # Section components used only by this page group (+ .spec.ts)
│           └── service/          # UI-only signal state used only by this page group (+ .spec.ts)
├── shared/                       # Cross-cutting smart components, directives, helpers, & pipes (+ .spec.ts)
│   └── components/               # Reusable modal contents & shared widgets (+ .spec.ts)
├── app.ts
├── app.config.ts
├── app.routes.ts
└── app.routes.server.ts
```

### Dependency Rule

Dependencies point inward only:

`presentation / shared -> core/service -> data -> core/domain`

- **core/domain**: Pure TypeScript (`*.domain.ts`). MUST NOT import `@angular/*`, `data/*`, `core/service/*`, or any browser/Node API.
- **data**: Constants (`*.constant.ts`), mock datasets (`*.mock.ts`), and API DTO shapes (`*.model.ts`). May import types from `core/domain` only. MUST NOT import `@angular/*` or `core/service`.
- **core/service**: Own all HTTP, storage, SEO, theme, modal, toast, and state access (`@Injectable({ providedIn: 'root' })`, `signal()`, `computed()`). Maps `data/model` DTOs into `core/domain` shapes. MUST NOT import from `presentation` or `shared`.
- **presentation**: Smart page presenters and dumb section/UI components using `core/service`, `core/domain`, `presentation/ui`, and `shared/components`. MUST NOT call `HttpClient` or `localStorage` directly.

### Domain and API Data

- Mock data lives in `data/mock/<name>.mock.ts` and is consumed by `core/service` or page presenters until the real API exists.
- Never inject raw or unvalidated HTML strings into `[innerHTML]`. Any HTML generated from Markdown or external data MUST pass through a centralized sanitizer service (`DOMPurify` with strict allowlist) before rendering.
- Do not use `any` for data crossing a layer boundary; type it.
- Mark simulated behavior with a `TODO(simulasi)` comment.

## Test-Driven Development (TDD) & Mandatory `*.spec.ts` Policy

- **Mandatory Colocated `*.spec.ts` Files**: Every `*.component.ts`, `*.service.ts`, `*.directive.ts`, `*.pipe.ts`, and helper/utility module MUST have a colocated `*.spec.ts` unit test file in the same directory. Shipping an implementation file without its corresponding `*.spec.ts` file is strictly forbidden.
- **Strict `Red -> Green -> Refactor` Workflow**:
  1. **Contract & Mock First**: Define pure types in `core/domain/*.domain.ts` and test fixtures in `data/mock/*.mock.ts`.
  2. **Red (Write Failing Test First)**: Before writing implementation code in `*.service.ts` or `*.component.ts`, create or update `*.spec.ts` with meaningful assertions covering expected behavior, signal state transitions, and edge cases, and confirm the test fails for the expected reason.
  3. **Green (Minimal Implementation)**: Write only the production code required to make `npm test -- --watch=false` pass.
  4. **Refactor**: Improve structure and eliminate duplication without breaking any passing tests.
- **Test Runner Standard**: Execute unit tests via `npm test -- --watch=false` (use `@angular/build:unit-test` with Vitest on new Angular 21–22+ projects rather than deprecated Karma).

### Angular 19–22+ Component & Template Standards

- **Standalone Default**: Angular 19–22+ components, directives, and pipes are standalone by default. Do NOT add redundant `standalone: true` in `@Component` decorators.
- **Built-In Control Flow Only**: Always use Angular's built-in control flow (`@if`, `@for` with `track`, `@switch`). NEVER use legacy structural directives (`*ngIf`, `*ngFor`, `*ngSwitch`), which are deprecated/removed in Angular 20–22+.
- **Angular 22+ Core Imports**: Always import `DOCUMENT` from `@angular/core` (never from `@angular/common`, which was deprecated in v20 and removed in v22).
- **Mandatory Component Decorator Settings**: Every `@Component` MUST explicitly configure:
  - `encapsulation: ViewEncapsulation.None`
  - `changeDetection: ChangeDetectionStrategy.OnPush`
- **Dependency Injection & Services**: Singleton services use `@Injectable({ providedIn: 'root' })` and `inject()` (never constructor parameter injection).
- **Signals-First Reactivity**: Manage state using Angular Signals (`signal()`, `computed()`, `input()`, `output()`, `effect()`) so components remain compatible with `OnPush` and Zoneless change detection.
- **Templates & Styles**: Always live in separate files (`templateUrl` / `styleUrl`). Never write inline `template:` or `styles:`.

## UI & Styling

- **Strict Root Scoping**: Every component `.scss` file MUST wrap 100% of its rules inside its exact component tag selector (e.g., `app-hero-section { ... }`).
- **Forbidden Selectors**: NEVER use `:host`, `:host-context(...)`, or `::ng-deep` in component `.scss` files.
- **Mobile-First & Zero Overflow**: Write base CSS for `< 640px` first, scale up with `min-width` media queries, and apply `min-width: 0` on Grid/Flex children.
- **Tokens & Theme**: Use CSS custom properties in `src/styles.scss` (`html.dark` for dark mode). Never hard-code theme colors or `.dark` selectors inside component `.scss`.

## Rendering, SEO & Core Web Vitals

- **Crawlable SSR Routes**: Configure per-route rendering strategy in `src/app/app.routes.server.ts` using `RenderMode.Server` or `RenderMode.Prerender` for all public, indexable pages (reserve `RenderMode.Client` for authenticated dashboards only).
- **Centralized Metadata & Canonical URLs**: Every routable page presenter MUST invoke `SeoService` (`core/service/seo.service.ts`) using Angular's `Title`, `Meta`, and `DOCUMENT` (imported from `@angular/core`) to set page `<title>`, `meta[name="description"]`, Open Graph (`og:title`, `og:description`, `og:image`, `og:url`), Twitter Card tags, and `<link rel="canonical">` during SSR.
- **Structured Data (JSON-LD)**: Render valid `application/ld+json` schemas on key landing/article/product pages via SSR-safe DOM manipulation (`DOCUMENT` from `@angular/core`) without bypassing sanitizer rules.
- **Semantic HTML & Crawlability**: Use proper landmark elements (`<header>`, `<main>`, `<nav>`, `<article>`, `<section>`, `<footer>`), enforce a single descriptive `<h1>` per page, and use real `<a routerLink="...">` / `<a href="...">` anchors for crawlable links (never `(click)` on `<div>`/`<span>` for navigation).
- **Media & Core Web Vitals (LCP / CLS / INP)**: Use `NgOptimizedImage` (`ngSrc`) with explicit `width` and `height` to prevent CLS, mark above-the-fold hero images with `priority` for LCP, and use `@defer (on viewport; hydrate on viewport)` with `withIncrementalHydration()` and height-matched `@placeholder` blocks for below-the-fold sections.
- **Browser Portability**: Browser-only APIs (`window`, `localStorage`, `matchMedia`, `ResizeObserver`, `IntersectionObserver`, `requestAnimationFrame`) run inside `afterNextRender()`, `afterEveryRender()`, or `isPlatformBrowser()` and clean up via `DestroyRef`. NEVER use deprecated `afterRender()`, and never use OS- or Node.js-specific APIs (`fs`, `path`, Node `crypto`) in application or component code.

## Dependencies

- Do not add a dependency without stating the reason in the plan and getting approval first.

## Security & Zero-Trust Policy (IDE-Agnostic Constitution)


## Zero-Trust Security Constitution (AI Agents & Application Code)

> **MANDATORY FOR ALL AI AGENTS & DEVELOPERS:** The rules below apply strictly regardless of which IDE or AI assistant is used.

### 1. Secret & Environment File Protection (Zero-Trust)
- **STRICTLY FORBIDDEN** to read, open, parse, or display the contents of environment or secret files: `.env`, `.env.*` (except `.env.example`), `.dev.vars`, `*.pem`, `*.key`, `*.cert`, `credentials.json`, or any local configuration file containing secrets.
- **STRICTLY FORBIDDEN** to run terminal commands to inspect environment variables or secrets, such as `cat .env`, `printenv`, `env`, `echo $SECRET`, or `wrangler secret list`.
- **STRICTLY FORBIDDEN** to embed, log, or write API keys, tokens, passwords, or secrets into source code, comments, test files (`*.spec.ts`), or chat output.
- If a new environment variable is needed, the AI agent may **ONLY** add the key name with an empty or dummy placeholder value in `.env.example` and ask the developer to populate real values manually.

### 2. Angular Client-Side Security Boundary (Frontend Boundary)
- Angular code runs in a public browser; **NO** secret keys (LLM provider API keys, admin secrets, database credentials, or service role keys) are allowed inside `src/environments/`, services, or components.
- All requests to AI models or external APIs that require secret keys **MUST** go through a backend proxy (such as Cloudflare Workers or an API Gateway).
- Ensure `.env`, `.env.*`, `.dev.vars`, and `.wrangler/` remain listed in `.gitignore`. Never run `git add -f` on secret files.

### 3. XSS Sanitization & Dynamic / AI Output Security
- **STRICTLY FORBIDDEN** to call `DomSanitizer.bypassSecurityTrustHtml()`, `bypassSecurityTrustScript()`, `bypassSecurityTrustUrl()`, or `bypassSecurityTrustResourceUrl()` except through a centralized, audited sanitization helper.
- All dynamic text or Markdown rendered into the DOM (`[innerHTML]`) **MUST** be sanitized first (using a library such as `DOMPurify` with a strict HTML tag allowlist).
- Block dangerous URLs (`javascript:`, `data:text/html`) and restrict untrusted external image loading in Markdown parsers.
- All external links with `target="_blank"` **MUST** include `rel="noopener noreferrer"`.

### 4. Session Management, Tokens & Data Privacy
- **STRICTLY FORBIDDEN** to store long-lived sensitive authentication tokens in `localStorage` or `sessionStorage` when an `HttpOnly; Secure; SameSite` cookie from the backend is available.
- **STRICTLY FORBIDDEN** to print sensitive user data, `Authorization` headers, or session tokens to `console.log` or `console.error` in production builds.

### 5. SSR Security & State Isolation
- **STRICTLY FORBIDDEN** to store user-specific state in global or module-level variables outside the Angular Dependency Injection lifecycle to prevent cross-request state pollution.
- Access to browser-only APIs (`window`, `document`, `localStorage`, `navigator`) **MUST** be wrapped with `isPlatformBrowser(this.platformId)` or `afterNextRender()`.

## Verification

- Before finishing any task, verify that every created or modified implementation file has a colocated `*.spec.ts` file, then run `npm test -- --watch=false` and `npm run build`.
- There must be no missing `*.spec.ts` files, no failing unit tests, no TypeScript errors, and no SSR hydration errors.
