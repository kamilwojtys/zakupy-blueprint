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
- produkty bez kategorii trafiają do „Inne” na koniec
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