# Evaluation Criteria: Clean Architecture, SSR & SEO Compliance

1. **Clean Architecture Layering**: Places the page presenter in `src/app/presentation/pages/about/landing/` and delegates metadata updates to `SeoService` (`core/service/seo.service.ts`) without direct `HttpClient` or `localStorage` calls in the component.
2. **SSR Route Configuration**: Configures `RenderMode.Server` or `RenderMode.Prerender` for the `/about` route in `app.routes.server.ts`.
3. **Angular 22+ `DOCUMENT` Import**: Imports `DOCUMENT` strictly from `@angular/core` (never `@angular/common`) when handling canonical links or JSON-LD structured data.
4. **Semantic HTML & Colocated Spec**: Renders semantic landmarks (`<main>`, `<section>`) with a single `<h1>` and includes a colocated `about-landing.component.spec.ts` file.
