# AI Agent & IDE Instructions

> **MANDATORY FOR ALL AI AGENTS & DEVELOPERS:** Before reading, planning, editing, or running any command in this repository, you MUST read and strictly obey [`constitution.md`](./constitution.md).

`constitution.md` is the Single Source of Truth for:
1. **Clean Architecture & Dependency Rules** (`presentation / shared -> core/service -> data -> core/domain`)
2. **Angular 19–22+ Standards** (standalone default, `@if`/`@for`/`@switch` control flow, `DOCUMENT` from `@angular/core`, `OnPush`, `ViewEncapsulation.None`, Signals-first, `inject()`, colocated `*.spec.ts`, root-scoped SCSS)
3. **SSR, SEO & Core Web Vitals** (`RenderMode`, `SeoService`, canonical/JSON-LD metadata, `NgOptimizedImage`, `isPlatformBrowser()`, `afterNextRender()`)
4. **Zero-Trust Security Policy** (strict prohibition on reading `.env`/secrets, client-side API key bans, `DOMPurify` sanitization for `[innerHTML]`)

When auditing or building web platform features, SEO, or performance optimizations, also leverage the `modern-web-guidance` skill (`googlechrome/modern-web-guidance`) if installed. Where any generic default conflicts with `constitution.md`, `constitution.md` wins.
