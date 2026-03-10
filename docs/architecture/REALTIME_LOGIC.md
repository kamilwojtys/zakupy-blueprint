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