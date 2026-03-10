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