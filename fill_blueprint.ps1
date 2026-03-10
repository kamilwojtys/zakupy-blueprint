$ErrorActionPreference = "Stop"

$root = Get-Location

function Write-Md {
    param(
        [string]$Path,
        [string]$Content
    )

    $full = Join-Path $root $Path
    $dir = Split-Path $full -Parent
    if (!(Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }

    $Content | Set-Content -Path $full -Encoding UTF8
}

Write-Md "docs\README.md" @'
# Zakupy App Blueprint

Dokumentacja projektu aplikacji zakupowej dla household:

- Kamil
- Kasia
- Kuba

## Stack
- Backend: NestJS + Fastify + Prisma + PostgreSQL
- Mobile: React Native + Expo (Android-first)
- Web: Next.js
- Hosting: Vultr VPS
- Domena: zakupy.netkam.online

## Spis dokumentów
- docs/product/PRODUCT_VISION.md
- docs/product/MVP_SCOPE.md
- docs/product/FEATURES.md
- docs/mobile/MOBILE_APP.md
- docs/web/WEB_PANEL.md
- docs/backend/AUTH.md
- docs/backend/API_SPEC.md
- docs/architecture/SYSTEM_ARCHITECTURE.md
- docs/architecture/DATABASE_SCHEMA.md
- docs/architecture/SMART_CATALOG.md
- docs/architecture/REALTIME_LOGIC.md
- docs/architecture/STORE_CATEGORY_ORDER.md
- docs/infra/ENVIRONMENT.md
- docs/infra/DEPLOYMENT_VULTR.md
'@

Write-Md "docs\product\PRODUCT_VISION.md" @'
# Product Vision

## Cel
Aplikacja ma być współdzielonym systemem zakupowym dla domu, a nie zwykłą checklistą.

## Główna logika
- domownicy dopisują brakujące produkty
- produkt ma kategorię i sklep
- ktoś jedzie do konkretnego sklepu
- kupione produkty schodzą z listy braków
- niekupione wracają na listę
- produkty dodane podczas aktywnej sesji są oznaczane badge `NOWY`

## Użytkownicy
- Kamil
- Kasia
- Kuba

## Platformy
### Android
Główna aplikacja do codziennego używania.

### Web
Pomocniczy panel do:
- dodawania produktów online
- zarządzania katalogiem
- konfiguracji sklepów i kategorii
- przeglądu historii

## Hosting
- Vultr VPS
- zakupy.netkam.online
'@

Write-Md "docs\product\MVP_SCOPE.md" @'
# MVP Scope

## V1
- Google login
- login + hasło jako backup
- jeden household
- 3 użytkowników z pełnym dostępem
- wspólna lista braków
- produkty z ilością, jednostką i notatką
- przypisanie produktu do sklepu
- przypisanie produktu do kategorii
- historia zakupów z datą dodania i realizacji
- sesja zakupowa dla konkretnego sklepu
- oznaczanie: kupione / nie znaleziono / częściowo kupione / pominięte
- smart catalog:
  - ulubione
  - najczęściej kupowane
  - ostatnio kupowane
  - chmura tagów
  - podpowiedzi
- list view i grid view
- zdjęcia produktów
- prosty panel web
- polling podczas aktywnej sesji zakupowej
- badge `NOWY`

## V2
- push notifications
- skanowanie kodów kreskowych
- wallet kodów sklepowych
- rozszerzone statystyki
- lepsze sugestie

## V3
- pełen realtime przez WebSocket
- szablony zakupów
- przypomnienia regularnych zakupów
- ceny i budżety
'@

Write-Md "docs\product\FEATURES.md" @'
# Full Feature List

## Household
- 1 household na start
- 3 użytkowników
- pełny dostęp dla wszystkich

## Produkty
Każdy produkt może mieć:
- nazwę
- kategorię
- domyślny sklep
- zdjęcie
- kod kreskowy
- domyślną ilość
- jednostkę
- notatkę
- flagę ulubione
- usage_count
- last_added_at
- last_bought_at

## Lista braków
Pozycja listy zawiera:
- product_id
- quantity
- unit
- note
- store_id
- status
- created_by
- created_at

## Zakupy
Trip:
- store
- started_by
- started_at
- finished_at
- status

Trip item:
- planned_qty
- bought_qty
- result
- completed_by
- completed_at

## Widoki
- list
- grid

## Statusy wyników
- bought
- not_found
- partial
- skipped

## Statystyki
- najczęściej kupowane
- ostatnio kupowane
- najczęściej dodawane
- dawno niekupowane

## Sklepy
- Lidl
- Biedronka
- Rossmann
- Apteka
- Warzywniak
'@

Write-Md "docs\mobile\MOBILE_APP.md" @'
# Mobile App

## Stack
- React Native
- Expo
- Android-first

## Ekrany
### Home
- skróty do sklepów
- ostatnia aktywność
- najczęściej kupowane
- przycisk dodania produktu

### Shared Needs List
- aktywne braki
- grupowanie po sklepie lub kategorii
- list/grid
- filtry
- kolorowe tagi sklepów

### Add Product
- wyszukiwarka
- ulubione
- najczęściej kupowane
- ostatnio kupowane
- kategorie
- chmura tagów
- formularz nowego produktu

### Product Catalog
- wszystkie produkty
- zdjęcia
- filtrowanie
- list/grid

### Shopping Mode
- aktywny sklep
- status kto robi zakupy
- sortowanie wg kolejności kategorii sklepu
- duże przyciski statusów
- badge NOWY

### History
- lista zakończonych zakupów
- filtry po sklepie i dacie

### Settings
- konto
- household
- preferowany widok

## UX
- szybkie dodawanie ma być szybsze niż ręczne pisanie
- aktywny shopping mode ma być wygodny jedną ręką
- grid view ma pokazywać większe zdjęcia produktów
'@

Write-Md "docs\web\WEB_PANEL.md" @'
# Web Panel

## Stack
- Next.js

## Cel
Pomocniczy panel do zarządzania systemem online.

## Funkcje V1
- logowanie
- podgląd aktywnej listy
- dodawanie produktów online
- zarządzanie katalogiem produktów
- edycja kategorii
- edycja sklepów
- konfiguracja kolejności kategorii per sklep
- przegląd historii
- podstawowe statystyki

## Widoki
### Dashboard
- status household
- ostatnia aktywność
- szybkie linki

### Products
- tabela katalogu produktów
- upload zdjęć
- edycja kategorii i sklepu

### Stores
- lista sklepów
- kolory
- aktywność

### Category Ordering
- drag and drop kategorii dla sklepu

### History
- lista sesji zakupowych
- filtry
'@

Write-Md "docs\backend\AUTH.md" @'
# Auth

## Metody logowania
### Google
Podstawowa metoda logowania.

### Email + password
Awaryjny backup.

## Wymagania
- rejestracja użytkownika
- logowanie
- logout
- sesja
- reset hasła

## Role
Na start brak złożonych ról.
Wszyscy członkowie household mają pełny dostęp.

## Rekomendacja
- JWT access token
- refresh token
- bcrypt dla haseł
'@

Write-Md "docs\backend\API_SPEC.md" @'
# API Spec

## Auth
POST /api/auth/register
POST /api/auth/login
POST /api/auth/google
POST /api/auth/refresh
POST /api/auth/logout

## Users
GET /api/users/me

## Households
GET /api/households/current
GET /api/households/current/members

## Stores
GET /api/stores
POST /api/stores
PUT /api/stores/:id

## Categories
GET /api/categories
POST /api/categories
PUT /api/categories/:id

## Store Category Order
GET /api/stores/:storeId/category-order
PUT /api/stores/:storeId/category-order

## Products
GET /api/products
GET /api/products/:id
POST /api/products
PUT /api/products/:id
POST /api/products/:id/image
POST /api/products/barcode/lookup

## Needs
GET /api/needs
POST /api/needs
PUT /api/needs/:id
DELETE /api/needs/:id

## Shopping Trips
GET /api/trips
POST /api/trips/start
POST /api/trips/:id/finish
GET /api/trips/:id

## Shopping Trip Items
PUT /api/trip-items/:id/result

## History / Stats
GET /api/history
GET /api/stats/top-products
GET /api/stats/recent-products
'@

Write-Md "docs\architecture\SYSTEM_ARCHITECTURE.md" @'
# System Architecture

## High level
Mobile App (Expo)
        |
        v
Backend API (NestJS + Fastify)
        |
        v
PostgreSQL
        |
        v
Local file storage on VPS

Web Panel (Next.js)
        |
        v
Backend API

## Hosting
- Vultr VPS
- domena: zakupy.netkam.online
- API: zakupy.netkam.online/api

## Storage
Lokalnie na VPS:
- zdjęcia produktów
- miniatury
- obrazy kodów sklepowych

## Realtime
Na start:
- polling na ekranie zakupów
Później:
- WebSocket
'@

Write-Md "docs\architecture\DATABASE_SCHEMA.md" @'
# Database Schema

## users
- id
- name
- email
- password_hash
- google_id
- created_at
- updated_at

## households
- id
- name
- created_at

## household_members
- id
- household_id
- user_id
- created_at

## stores
- id
- household_id
- name
- color
- icon
- created_at

## categories
- id
- household_id
- name
- icon
- created_at

## store_category_order
- id
- store_id
- category_id
- sort_order

## products
- id
- household_id
- name
- normalized_name
- category_id
- default_store_id
- image_url
- barcode
- default_quantity
- default_unit
- default_note
- is_favorite
- usage_count
- last_added_at
- last_bought_at
- created_at
- updated_at

## needs
- id
- household_id
- product_id
- store_id
- quantity
- unit
- note
- status
- created_by_user_id
- created_at
- updated_at
- resolved_at

## shopping_trips
- id
- household_id
- store_id
- started_by_user_id
- started_at
- finished_at
- status

## shopping_trip_items
- id
- shopping_trip_id
- need_id
- product_id
- planned_qty
- bought_qty
- result
- note
- is_new_during_trip
- created_at
- completed_at
- completed_by_user_id

## activity_log
- id
- household_id
- user_id
- action_type
- entity_type
- entity_id
- metadata_json
- created_at
'@

Write-Md "docs\architecture\SMART_CATALOG.md" @'
# Smart Catalog

## Cel
Zmniejszyć liczbę ręcznie wpisywanych produktów.

## Sekcje
### Ulubione
Produkty oznaczone ręcznie jako favorite.

### Najczęściej kupowane
Liczone na podstawie historii.

### Ostatnio kupowane
Produkty ostatnio zrealizowane lub dodane.

### Kategorie
Szybki wybór z katalogu kategorii.

### Chmura tagów
Najczęściej używane produkty jako szybkie tagi.

### Podpowiedzi
Autocomplete po:
- nazwie
- normalized_name
- historii użycia

## Logika
- jeśli produkt już istnieje, dodawany jest z katalogu
- jeśli produkt nie istnieje, tworzy się nowy
- nowy produkt od razu zapisuje się w katalogu

## Pola wspierające
- usage_count
- last_added_at
- last_bought_at
- is_favorite
- default_store_id
- category_id
'@

Write-Md "docs\architecture\REALTIME_LOGIC.md" @'
# Realtime Logic

## V1
Bez pełnych WebSocketów.

## Mechanizm
- ekran aktywnej sesji zakupowej odpytuje backend co kilka sekund
- backend zwraca aktualny stan tripu
- jeśli pojawił się nowy produkt dla tego samego sklepu, mobile go pokazuje

## Badge NOWY
Produkt dodany w trakcie aktywnej sesji:
- trafia do tripu
- dostaje flagę is_new_during_trip = true
- UI pokazuje badge NOWY

## Reguła dodawania do aktywnej sesji
Jeśli:
- istnieje aktywny trip
- nowy produkt ma ten sam store_id

to:
- dopnij produkt do tej aktywnej sesji

Jeśli sklep jest inny:
- zostaw produkt na ogólnej liście braków

## V2
- push notification
- treść np. "Nowy produkt dodany do listy Lidl"

## V3
- pełen realtime przez WebSocket
'@

Write-Md "docs\architecture\STORE_CATEGORY_ORDER.md" @'
# Store Category Order

## Założenie
Sortowanie nie jest per produkt, tylko per kategoria w danym sklepie.

## Przykład Lidl
1. Warzywa i owoce
2. Pieczywo
3. Nabiał
4. Mięso i wędliny
5. Mrożonki
6. Napoje
7. Produkty suche
8. Słodycze
9. Chemia domowa
10. Kosmetyki

## Przykład Rossmann
1. Promocje / wejście
2. Kosmetyki
3. Higiena
4. Dziecko
5. Chemia domowa
6. Suplementy

## Zasady
- każdy sklep ma własną kolejność kategorii
- produkty bez kategorii trafiają do Inne na koniec
- web panel musi umożliwiać zmianę kolejności

## Implementacja
Tabela:
- store_id
- category_id
- sort_order

## UI
Na ekranie zakupów:
- domyślne sortowanie: alejki sklepu
- grupowanie po kategorii
- możliwość zwijania sekcji
'@

Write-Md "docs\infra\ENVIRONMENT.md" @'
# Environment

## Backend
- NODE_ENV
- PORT
- DATABASE_URL
- JWT_SECRET
- JWT_REFRESH_SECRET
- GOOGLE_CLIENT_ID
- GOOGLE_CLIENT_SECRET
- STORAGE_ROOT
- APP_BASE_URL

## Web
- NEXT_PUBLIC_API_URL

## Mobile
- EXPO_PUBLIC_API_URL

## Storage
Na VPS:
- /var/www/zakupy/storage/products
- /var/www/zakupy/storage/store-codes
- /var/www/zakupy/storage/tmp
'@

Write-Md "docs\infra\DEPLOYMENT_VULTR.md" @'
# Deployment Vultr

## Cel
Hostowanie całego systemu na VPS Vultr.

## Komponenty
- PostgreSQL
- NestJS API
- Next.js web panel
- lokalny storage plików
- reverse proxy nginx

## Rekomendowany układ
- /var/www/zakupy/apps/api
- /var/www/zakupy/apps/web
- /var/www/zakupy/storage
- /var/www/zakupy/docker

## Kroki
1. przygotuj VPS Ubuntu
2. zainstaluj Docker i Docker Compose
3. skonfiguruj PostgreSQL
4. uruchom backend
5. uruchom web panel
6. skonfiguruj nginx
7. dodaj SSL przez Let's Encrypt
8. podłącz domenę zakupy.netkam.online

## Backup
- dump PostgreSQL
- backup storage
- backup env files
'@

Write-Host ""
Write-Host "Blueprint files created successfully." -ForegroundColor Green
Write-Host "Now commit them in GitHub Desktop and click Push origin." -ForegroundColor Green