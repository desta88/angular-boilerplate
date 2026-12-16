# desta88 Multi-Agent Skills

Koleksi **Multi-Agent Skills** berbasis standar terbuka (**Agent Skills Standard**), kompatibel lintas seluruh AI coding agent dan IDE:
- **Claude Code**
- **Cursor**
- **Roo Code**
- **Windsurf**
- **GitHub Copilot**
- **Gemini CLI / Antigravity**
- **OpenAI Codex CLI**

---

## Cara Install (Multi-Agent)

### Opsi 1: Via Tessl CLI (Otomatis Sinkron ke Semua Agent di Workspace)
```bash
npx tessl i github:desta88/skills --skill angular-clean-boilerplate
```

### Opsi 2: Via Open Agent Skills CLI (Pilih Agent Secara Interaktif / Global)
```bash
npx skills add desta88/skills --skill angular-clean-boilerplate
```

### Opsi 3: Via Installer Script Lokal (Windows / macOS / Linux)
Jika clone repository ini secara lokal, jalankan skrip installer untuk menyalin skill ke seluruh direktori global (`~/.claude`, `~/.cursor`, `~/.roo`, `~/.windsurf`, `~/.gemini`, `~/.codex`, `~/.github`):
- **macOS / Linux / Git Bash:** `bash scripts/install-all-agents.sh`
- **Windows (PowerShell):** `powershell -ExecutionPolicy Bypass -File scripts\install-all-agents.ps1`

---

## Fitur Utama Boilerplate

1. **Standar `SKILL.md` Universal**: Tidak bergantung pada tool khusus satu vendor AI.
2. **Single Source of Truth (`constitution.md`) + Auto-Bridge**: Otomatis membuat file jembatan untuk setiap IDE (`AGENTS.md`, `CLAUDE.md`, `.cursor/rules/constitution.mdc`, `.github/copilot-instructions.md`) yang semuanya merujuk ke `constitution.md`.
3. **Unit Tests Aktif Secara Default**: Pipeline CI/CD (`ci-cd.yml`) dan verifikasi lokal menjalankan `npm test -- --watch=false` serta `npm run build` secara default.

## Struktur Repository

```text
.
├── README.md
├── scripts/
│   ├── install-all-agents.sh
│   └── install-all-agents.ps1
└── skills/
    └── angular-clean-boilerplate/
        ├── SKILL.md
        └── references/
            ├── constitution.md
            ├── agents-bridge.md
            ├── gitignore.template
            ├── env.example
            └── ci-cd.yml
```
