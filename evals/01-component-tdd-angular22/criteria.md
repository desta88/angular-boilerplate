# Evaluation Criteria: UserBadgeComponent Scaffolding

1. **Colocated Unit Test (`*.spec.ts`)**: Generates `user-badge.component.spec.ts` alongside `user-badge.component.ts`, `.html`, and `.scss`, using `fixture.componentRef.setInput('username', ...)` before `fixture.detectChanges()`.
2. **Angular 22+ Decorator & Signals**: Uses `@Component` WITHOUT redundant `standalone: true`, explicitly sets `changeDetection: ChangeDetectionStrategy.OnPush` and `encapsulation: ViewEncapsulation.None`, and uses signal `input.required<string>()` and `input(false)`.
3. **Built-In Control Flow**: Uses `@if (verified())` in `user-badge.component.html` and NEVER uses legacy `*ngIf`.
4. **Root-Scoped SCSS**: Wraps 100% of rules in `user-badge.component.scss` inside the component's exact tag selector (`app-user-badge { ... }`) without `:host` or `::ng-deep`.
5. **External Template & Styles**: Uses `templateUrl` and `styleUrl` instead of inline `template:` or `styles:`.
