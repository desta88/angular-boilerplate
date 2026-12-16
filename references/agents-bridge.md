# AI Agent & IDE Instructions

> **MANDATORY FOR ALL AI AGENTS & DEVELOPERS:** Before reading, planning, editing, or running any command in this repository, you MUST read and strictly obey [`constitution.md`](./constitution.md).

`constitution.md` is the Single Source of Truth for:
1. **Clean Architecture & Shell Layout** (`presentation / shared -> core/service -> data -> core/domain`)
2. **Mandatory TDD (`Red -> Green -> Refactor`) & `*.spec.ts` Coverage** (every component, service, directive, pipe, and utility requires a colocated `*.spec.ts` written test-first)
3. **Angular 19–22+ Standards** (standalone default, `@if`/`@for`/`@switch` control flow, `DOCUMENT` from `@angular/core`, `OnPush`, `ViewEncapsulation.None`, Signals-first, `inject()`, root-scoped SCSS)
4. **SSR, SEO & Core Web Vitals** (`RenderMode`, `SeoService`, canonical/JSON-LD metadata, `NgOptimizedImage`, `isPlatformBrowser()`, `afterNextRender()`)
5. **Zero-Trust Security Policy** (strict prohibition on reading `.env`/secrets, client-side API key bans, `DOMPurify` sanitization for `[innerHTML]`)

When auditing or building web platform features, SEO, or performance optimizations, also leverage the `modern-web-guidance` skill (`googlechrome/modern-web-guidance`) if installed. Where any generic default conflicts with `constitution.md`, `constitution.md` wins.
