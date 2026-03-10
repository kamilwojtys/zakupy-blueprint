# Product Vision

## Wizja produktu

Zakupy to wspó³dzielona aplikacja zakupowa dla jednego household, u¿ywana przez 3 osoby:

- Kamil
- Kasia
- Kuba

Aplikacja ma rozwi¹zywaæ codzienny problem wspólnego pamiêtania o brakuj¹cych rzeczach w domu oraz wygodnego robienia zakupów w ró¿nych sklepach.

To nie ma byæ zwyk³a lista checkboxów, tylko prosty system domowych zakupów oparty o:

- wspóln¹ listê braków
- katalog produktów
- przypisanie do sklepu
- sesje zakupowe
- historiê zakupów
- inteligentne szybkie dodawanie

## G³ówny problem u¿ytkownika

W domu ró¿ne osoby przypominaj¹ sobie o brakuj¹cych rzeczach w ró¿nym czasie. Czêsto jedna osoba jest ju¿ w sklepie, a druga dopiero wtedy dopisuje potrzebny produkt. Standardowe listy zakupowe s³abo obs³uguj¹:

- wspólne u¿ywanie przez kilka osób
- filtrowanie po sklepie
- pozostawianie niekupionych produktów na liœcie
- szybkie dodawanie typowych produktów
- logiczne przechodzenie przez sklep wed³ug kategorii

## Cel produktu

Stworzyæ aplikacjê, która:

- pozwala wszystkim cz³onkom household dodawaæ produkty na bie¿¹co
- grupuje produkty wed³ug sklepu i kategorii
- wspiera tryb „ktoœ robi teraz zakupy”
- pokazuje nowe produkty dodane podczas aktywnych zakupów
- pozwala szybko dodawaæ produkty z katalogu, ulubionych i najczêœciej kupowanych
- zachowuje historiê tego, co zosta³o kupione i czego nie uda³o siê kupiæ

## G³ówne filary produktu

### 1. Shared household shopping
Wszyscy cz³onkowie household wspó³dziel¹ jedn¹ bazê produktów i potrzeb zakupowych.

### 2. Store-first shopping flow
Produkty s¹ przypisane do sklepów, np.:

- Lidl
- Biedronka
- Rossmann
- Apteka
- Warzywniak

Dziêki temu zakupy robi siê per sklep, a nie z jednej chaotycznej listy.

### 3. Smart catalog
Produkty dodane raz trafiaj¹ do katalogu i póŸniej mo¿na je szybko dodawaæ ponownie bez rêcznego wpisywania.

### 4. Shopping mode
Osoba bêd¹ca w sklepie uruchamia sesjê zakupow¹ i widzi tylko produkty dla konkretnego sklepu, posortowane zgodnie z kolejnoœci¹ kategorii w sklepie.

### 5. History and learning
System zapamiêtuje zakupy i wykorzystuje historiê do:

- najczêœciej kupowanych produktów
- ostatnio kupowanych produktów
- ulubionych
- sugestii i szybkiego dodawania

## Platformy

### G³ówna
Android app

### Pomocnicza
Web panel do:
- przegl¹dania
- dodawania produktów
- prostego zarz¹dzania katalogiem
- konfiguracji kategorii i sklepów

## Model wdro¿enia

- backend i baza na w³asnym VPS Vultr
- publiczny dostêp online przez `zakupy.netkam.online`
- storage zdjêæ i plików lokalnie na VPS na start

## D³ugofalowa wizja

W przysz³oœci aplikacja mo¿e byæ rozbudowana o:

- zdjêcia produktów
- skanowanie kodów kreskowych
- kody sklepowe
- powiadomienia push
- lepsze sugestie zakupowe
- statystyki
- tryb bardziej realtime
