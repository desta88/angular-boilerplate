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

> **MANDATORY FOR ALL AI AGENTS & DEVELOPERS:** Aturan di bawah ini berlaku mutlak terlepas dari IDE atau AI assistant yang digunakan.

### 1. Larangan Akses File Sensitif & Credential
- **DILARANG KERAS** membaca, membuka, mem-parse, atau menampilkan isi file environment dan rahasia: `.env`, `.env.*` (kecuali `.env.example`), `.dev.vars`, `*.pem`, `*.key`, `*.cert`, `credentials.json`, atau file konfigurasi lokal yang berisi secret.
- **DILARANG** menjalankan perintah terminal untuk menginspeksi environment/secret seperti `cat .env`, `printenv`, `env`, `echo $SECRET`, atau `wrangler secret list`.
- **DILARANG** menyisipkan, me-log, atau menuliskan API key, token, password, atau secret ke dalam kode sumber, komentar, file test (`.spec.ts`), maupun output chat.
- Jika membutuhkan variabel environment baru, AI agent **HANYA** boleh menambahkan nama key dengan nilai placeholder kosong/dummy di `.env.example` dan meminta developer mengisinya secara manual.

### 2. Batas Keamanan Client-Side Angular (Frontend Boundary)
- Kode Angular berjalan di browser publik; **TIDAK BOLEH** ada secret key (LLM provider API key, admin secret, database credential, service role key) di dalam `src/environments/`, service, maupun komponen.
- Seluruh request ke model AI atau API eksternal yang membutuhkan secret key **WAJIB** melewati backend proxy (Cloudflare Workers / API Gateway).
- Pastikan `.env`, `.env.*`, `.dev.vars`, dan `.wrangler/` selalu tercatat di `.gitignore`. Dilarang melakukan `git add -f` pada file rahasia.

### 3. Sanitasi XSS & Keamanan Rendering Output Dynamic/AI
- **DILARANG** menggunakan `DomSanitizer.bypassSecurityTrustHtml()`, `bypassSecurityTrustScript()`, `bypassSecurityTrustUrl()`, atau `bypassSecurityTrustResourceUrl()` kecuali melalui fungsi sanitasi terpusat yang telah diaudit.
- Semua respons teks/Markdown dinamis yang dirender ke DOM (`[innerHTML]`) **WAJIB** disanitasi terlebih dahulu (menggunakan library seperti `DOMPurify` dengan allowlist tag HTML yang ketat).
- Blokir URL berbahaya (`javascript:`, `data:text/html`) dan batasi pemuatan gambar eksternal tak dikenal pada Markdown parser.
- Semua tautan eksternal dengan `target="_blank"` **WAJIB** menyertakan `rel="noopener noreferrer"`.

### 4. Manajemen Sesi, Token & Privasi Data
- **DILARANG** menyimpan token autentikasi sensitif jangka panjang di `localStorage` atau `sessionStorage` jika tersedia `HttpOnly; Secure; SameSite` cookie dari backend.
- **DILARANG** mencetak data sensitif pengguna, header `Authorization`, atau token sesi ke `console.log` / `console.error` pada build production.

### 5. Keamanan SSR & Isolasi State
- **DILARANG** menyimpan state spesifik pengguna di variabel global/module-level di luar siklus hidup Angular Dependency Injection untuk mencegah kebocoran data antar-pengguna (*cross-request state pollution*).
- Akses ke API khusus browser (`window`, `document`, `localStorage`, `navigator`) **WAJIB** dibungkus dengan `isPlatformBrowser(this.platformId)` atau `afterNextRender()`.

## Verification

- Before finishing any task, verify that every created/modified implementation file has a colocated `*.spec.ts` file, then run `npm test -- --watch=false` and `npm run build`.
- There must be no missing `*.spec.ts` files, no failing unit tests, no TypeScript errors, and no SSR hydration errors.
