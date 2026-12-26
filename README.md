# *Clayomierz*; vertical slice

Praktyczna część pracy magisterskiej pt. *Haptyczna narracja. Granice i możliwości wykorzystania tradycyjnego rękodzieła w projektowaniu gier wideo. Praca projektowa* (Technologie cyfrowe w animacji kultury, II stopień, UMCS w Lublinie).

Projekt realizuje metodę *research-through-design* i jest rozwinięciem animacji poklatkowej z pracy licencjackiej *Gry ulepione. Proces tworzenia claymation w grach wideo. Praca projektowa*.

## O projekcie

Krótka platformówka akcji 2.5D osadzona w ulepionej wersji Sandomierza. Wykorzystuje fizycznie wykonane i zdigitalizowane zasoby, żeby sprawdzić w warunkach rozgrywki:

- spójność różnych prawdziwych materiałów, zdygitalizowanych w Godot Engine,
- kompromis między *jitteringiem* animacji poklatkowej a responsywnością sterowania,
- czytelność sylwetek i haptycznego UI na fakturowanym tle.

Pełne założenia i zakres MVP: [`docs/gdd.md`](docs/gdd.md).

## Jak uruchomić

- **Silnik:** Godot Engine `[wersja, np. 4.x -- renderer Forward+]`

1. Sklonuj repozytorium.
2. W Godot Engine wybierz **Import** i wskaż **`src/project.godot`** (korzeniem projektu `res://` jest folder `src/`, nie główny katalog repo).
3. Uruchom projekt (`F5`).

### Sterowanie (MVP)

| Akcja | Klawisz |
| :--- | :--- |
| Ruch lewo / prawo | `[np. A / D lub strzałki]` |
| Skok | `[np. Spacja]` |
| Atak igłą | `[np. LPM / J / X]` |
| Restart (po porażce) | `[np. R / Enter]` |

## Struktura repozytorium

```text
.
├── docs/                  # One-Pager GDD, CHANGELOG i notatki techniczne
└── src/                   # Właściwy projekt Godota (res://)
    ├── addons/            # Zewnętrzne wtyczki (kolor folderu: Gray)
    ├── autoload/          # Singletony, np. game_manager.gd (Default / Yellow)
    ├── entities/          # Postacie i obiekty 3D: walgierz, red_boss, clay_blob (Red)
    ├── levels/            # Sceny poziomów, np. 01_sandomierz_gate (Orange)
    ├── script_templates/  # Szablony skryptów (Gray)
    ├── shared/            # Zasoby współdzielone: audio, fonts, materials, scripts, ui (Teal)
    ├── ui/                # HUD, menu, plansze napisowe (Green)
    └── project.godot
```

Assety danej postaci lub poziomu trzymane są razem z jej sceną i skryptem.
Konwencje kodu i nazewnictwa plików trzymane są w standardzie GDScript (zgodnie z dokumentacją Godota).

## Status projektu

- [x] Konspekt, bibliografia i *One Pager*
- [x] Konfiguracja repozytorium i struktury projektu Godot
- [ ] Greybox poziomu `01_snd` i podstawowy ruch/walka
- [ ] Retopologia, *baking* tekstur i skan tkaniny
- [ ] Integracja finalnych assetów, oświetlenia i haptycznego UI
- [ ] Testy, poprawki i ewaluacja

## Źródła zewnętrzne i licencje

Wszystkie modele, tekstury i kod są autorskie, o ile nie zaznaczono inaczej poniżej.

| Zasób | Autor / źródło | Licencja |
| :--- | :--- | :--- |
| SFX / ambienty | `[uzupełnić linki, np. Freesound]` | `[np. CC0 / CC BY 4.0]` |
| Fonty (plansze napisowe / UI) | `[uzupełnić]` | `[np. OFL]` |

## Licencja repozytorium

`[Wszelkie prawa zastrzeżone do czasu obrony pracy magisterskiej]`

## Kontakt i dokumentacja pracy

- Autor: Jakub Daniel Wójcik (`W00jo`)
- Rozprawa pisemna (konspekt, rozdziały, bibliografia): `[prowadzona osobno w Zettlr]`
