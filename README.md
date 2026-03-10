# Zakupy Blueprint

Dokumentacja produktu i architektury dla aplikacji zakupowej:

- Android app jako g³ówny kana³ u¿ycia
- prosty panel webowy do podgl¹du i zarz¹dzania produktami
- backend i baza na VPS Vultr
- domena docelowa: `zakupy.netkam.online`

## Cel projektu

Stworzyæ wspó³dzielon¹ aplikacjê zakupow¹ dla household:

- Kamil
- Kasia
- Kuba

Aplikacja ma umo¿liwiaæ:

- wspólne dodawanie brakuj¹cych produktów
- przypisywanie produktów do sklepów
- wygodne zakupy w trybie sklepowym
- zachowanie historii zakupów
- szybkie dodawanie z inteligentnego katalogu produktów
- porz¹dkowanie listy wed³ug kolejnoœci kategorii w sklepie
- przysz³¹ rozbudowê o zdjêcia, skanowanie kodów, powiadomienia push i kody sklepowe

## Struktura dokumentacji

### Product
- `docs/product/PRODUCT_VISION.md`
- `docs/product/MVP_SCOPE.md`
- `docs/product/FEATURES.md`

### Architecture
- `docs/architecture/SYSTEM_ARCHITECTURE.md`
- `docs/architecture/DATABASE_SCHEMA.md`
- `docs/architecture/STORE_CATEGORY_ORDER.md`
- `docs/architecture/REALTIME_LOGIC.md`
- `docs/architecture/SMART_CATALOG.md`

### Backend
- `docs/backend/API_SPEC.md`
- `docs/backend/AUTH.md`

### Mobile
- `docs/mobile/MOBILE_APP.md`
- `docs/mobile/SCREEN_FLOWS.md`

### Web
- `docs/web/WEB_PANEL.md`

### Infra
- `docs/infra/DEPLOYMENT_VULTR.md`
- `docs/infra/ENVIRONMENT.md`

### Planning
- `docs/planning/ROADMAP.md`
- `docs/planning/CODEX_WORKFLOW.md`
- `docs/planning/OPEN_QUESTIONS.md`

## Za³o¿enia technologiczne

- Backend: NestJS + Fastify
- ORM: Prisma
- Database: PostgreSQL
- Mobile: React Native + Expo (Android-first)
- Web: Next.js
- Hosting: Vultr VPS
- Storage plików: lokalnie na VPS na start

## Status

Blueprint / planowanie przed implementacj¹.
Repo s³u¿y jako dokumentacja wejœciowa dla Codex Code i póŸniejszego repo aplikacji.
