# System Architecture

## High Level Architecture

System sk³ada siê z trzech g³ównych warstw:

Mobile App (Android)
Web Panel
Backend API
Database
File Storage

@'
# System Architecture

## High Level Architecture

System sk³ada siê z piêciu g³ównych warstw:

- Mobile App (Android)
- Web Panel
- Backend API
- Database
- File Storage

## Przep³yw

Mobile App i Web Panel komunikuj¹ siê z Backend API przez REST.

Backend korzysta z PostgreSQL przez Prisma ORM.

Pliki, takie jak zdjêcia produktów i w przysz³oœci kody sklepowe, s¹ przechowywane lokalnie na VPS.

## Diagram logiczny

Mobile App (React Native Expo)
        |
        | REST API
        v
Backend (NestJS + Fastify)
        |
        | Prisma ORM
        v
PostgreSQL
        |
        v
Local Storage (images, codes)

Web Panel (Next.js)
        |
        | REST API
        v
Backend (NestJS + Fastify)

## Backend

Framework:
- NestJS
- Fastify adapter

Dlaczego:
- dobra architektura modu³owa
- TypeScript-first
- ³atwa organizacja wiêkszego projektu
- wygodny podzia³ na modu³y domenowe

Planowane modu³y backendu:
- auth
- users
- households
- stores
- categories
- products
- needs
- shopping_trips
- stats

## Database

Database:
- PostgreSQL

ORM:
- Prisma

Dlaczego:
- dobra integracja z TypeScript
- czytelny schema model
- wygodne migracje
- dobre seedowanie danych startowych

## Mobile

Framework:
- React Native + Expo

Za³o¿enia:
- Android-first
- g³ówny kana³ codziennego u¿ycia
- widoki listy i gridu
- tryb zakupów dla konkretnego sklepu

## Web Panel

Framework:
- Next.js

Rola panelu:
- prosty podgl¹d online
- dodawanie produktów
- przegl¹danie katalogu
- prosta konfiguracja sklepów i kategorii
- nie jest g³ównym interfejsem do zakupów

## Hosting

Œrodowisko:
- w³asny VPS Vultr

Docelowa domena:
- zakupy.netkam.online

## Storage

Na start lokalny storage na VPS, np.:
- /var/www/zakupy/storage/products
- /var/www/zakupy/storage/codes

## Realtime

Na start:
- bez WebSocket
- polling tylko podczas aktywnej sesji zakupowej
- odœwie¿anie co 5–10 sekund

Push notifications:
- planowane w V2
