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