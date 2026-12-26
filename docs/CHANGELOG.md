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
### Kompromisy i obserwacje (pod Rozdział 4)
- 
-->

## [0.1.0] - 2026-12-26

### Dodano

- Utworzono repozytorium projektu z podziałem na `docs/` oraz `src/` jako właściwy katalog `res://`.
- Wprowadzono strukturę *by entity* w `src/` (`autoload/`, `entities/`, `levels/`, `shared/`, `ui/`).
- Dodano `.gitignore` (ignorujący `.godot/`, pliki lock LibreOffice, backupy Blendera oraz surowe pliki w `raw_assets/`) i `.gitattributes` (poprawne rozpoznawanie GDScript i końce linii LF).
