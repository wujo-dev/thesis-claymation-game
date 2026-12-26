# Changelog

Dziennik zmian i decyzji produkcyjnych dla *vertical slice* *Clayomierza*, części praktycznej pracy magisterskiej.

Format luźno oparty o [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) z dodatkową sekcją **Kompromisy i obserwacje** na notatki do Rozdziału 4 (wersje robocze `0.x.y`, tag `1.0.0` docelowo na obronę).

## [Unreleased]

<!-- Wzór wpisu:
### Dodano
- 
### Zmieniono
- 
### Naprawiono
- 
### Usunięto
- 
### Kompromisy i obserwacje (pod koniec projektu)
- 
-->

## [0.1.0] - 2026-12-26

### Dodano

- Zaktualizowano strukturę repozytorium projektu z podziałem na `docs/` oraz `src/` jako właściwy katalog `res://`.
- Wprowadzono strukturę *by entity* w `src/` (`autoload/`, `entities/`, `levels/`, `shared/`, `ui/`).
- Dodano `.gitignore` i `.gitattributes`.
- Utworzono scenę testową `gym.tscn` (w `levels/sandbox/`)z **CSGBoxami** do testowania wstępnych założeń i kolizji.
- Zaimplementowano podstawowy kontroler 2.5D bohatera (`Walgierz`)[^1].
  - poruszanie w osi lewo/prawo i góra/dół z blokadą osi Z (głębi(?)), zwykły skok (`Spacja`) z *coyote time* oraz rozdzielony, ładowany ***Squish jump*** (`S` + `Spacja`) z "wgniataniem się" postaci, jak u sprężyny.
- Dodano globalny `GameManager` (singleton/autoload) obsługujący system HP, system restartu i *game over*.
- Dodano wypadające z bohatera bloby plasteliny (`ClayBlob`) z opóźnieniem podniesienia, odnawiające HP po wejściu w obiekt.
- Dodano tymczasowy HUD testowy (`UI`), bezpośrednio w scenie `gym.tscn`, wyświetlający statystyki wyżej wymienione.

### Naprawiono

- Usunięto błąd odczytu `global_position` (`!is_inside_tree()`) występujący przy próbie wyrzucenia bloba plasteliny w trakcie przeładowywania sceny po utracie całego HP.

### Znane błędy

- Ekran *Game Over* pozostaje widoczny po restarcie / nie znika zgodnie z oczekiwaniami.
- Po puszczeniu przycisku kucania (`S`) postać nadal porusza się ze zmniejszoną prędkością; dopiero wykonanie skoku przywraca pełną prędkość ruchu.

### Notatki

- Muszę pokolorować te bryłki, kapsuły i inne elementy w `gym.tscn`
