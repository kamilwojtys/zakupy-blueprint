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