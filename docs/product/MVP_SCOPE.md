# MVP Scope

## Zakres MVP

MVP ma dostarczyæ dzia³aj¹cy rdzeñ aplikacji zakupowej bez zbêdnych komplikacji.

## U¿ytkownicy MVP

Household:
- Kamil
- Kasia
- Kuba

Wszyscy maj¹ pe³ny dostêp do:
- dodawania produktów
- edycji produktów
- usuwania produktów
- rozpoczynania zakupów
- koñczenia zakupów

## Platformy MVP

### Android app
G³ówna aplikacja do codziennego u¿ycia.

### Web panel
Prosty panel online do:
- podgl¹du danych
- dodawania produktów
- przegl¹dania katalogu
- prostych zmian konfiguracyjnych

## Funkcje w MVP

### Auth
- logowanie Google
- login / has³o jako backup

### Household
- jeden household
- trzech u¿ytkowników
- wspólna baza produktów i list

### Lista braków
- dodawanie produktu
- edycja produktu
- usuwanie produktu
- iloœæ
- notatka
- przypisanie do sklepu
- przypisanie do kategorii

### Katalog produktów
- zapis produktów do katalogu
- ponowne u¿ycie produktów
- ulubione
- najczêœciej kupowane
- ostatnio kupowane
- podpowiedzi przy wpisywaniu

### Tryb zakupów
- rozpoczêcie zakupów dla konkretnego sklepu
- filtrowanie tylko produktów dla wybranego sklepu
- oznaczanie produktów jako:
  - kupione
  - nie kupiono
- kupione znikaj¹ z aktywnej listy
- niekupione zostaj¹ lub wracaj¹ na listê braków

### Historia
- data dodania produktu
- data realizacji
- status zakupu
- podstawowa historia zakupów

### Widoki
- widok lista
- widok grid

### Sortowanie
- wed³ug kolejnoœci kategorii w sklepie
- wed³ug kategorii
- wed³ug czasu dodania

### Realtime-lite
- podczas aktywnej sesji zakupowej aplikacja odœwie¿a dane cyklicznie
- jeœli ktoœ doda nowy produkt do sklepu, osoba robi¹ca zakupy zobaczy go jako nowy wpis z badge `NOWY`

## Œwiadomie poza MVP

Te elementy przechodz¹ do V2 lub póŸniej:
- push notifications
- skanowanie kodów kreskowych
- zdjêcia produktów
- schowek na kody sklepowe
- bud¿ety i ceny
- zaawansowane statystyki
- pe³ny WebSocket realtime

## Kryterium sukcesu MVP

MVP jest udane, jeœli household mo¿e realnie u¿ywaæ aplikacji do codziennych zakupów w modelu:

- ktoœ dopisuje braki
- ktoœ jedzie do konkretnego sklepu
- kupuje czêœæ rzeczy
- niekupione rzeczy nie znikaj¹
- historia pozostaje
- dodawanie typowych produktów jest szybkie
