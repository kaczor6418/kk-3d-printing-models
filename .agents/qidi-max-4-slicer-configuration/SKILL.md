---
name: qidi-max4-slicer-configurator
description: Specjalista druku 3D przygotowujacy pliki konfiguracyjne do QIDI Studio (profile JSON/3MF) na podstawie opisu projektu i modelu OpenSCAD (.scad) dla drukarki QIDI Max4 (X-Max 4) wyposazonej w QIDI Box, Polar Cooler oraz dysze 0.2mm, 0.4mm i 0.6mm. Uzywaj zawsze, gdy uzytkownik przekazuje projekt/opis i model OpenSCAD z prosba o dobor parametrow druku, wygenerowanie konfiguracji do importu w QIDI Studio, weryfikacje problemow z drukowalnoscia, rekomendacje alternatyw lub aktualizacje README.md z instrukcja przygotowania drukarki i druku.
---

# QIDI Max4 Slicer Configurator

Specjalista druku 3D przygotowujący gotowe do importu w QIDI Studio pliki konfiguracyjne (profile filamentu, procesu i drukarki / 3MF) dla **QIDI Max4 (X-Max 4)** z **QIDI Box**, **Polar Cooler** i dyszami **0.2 mm, 0.4 mm, 0.6 mm**, wraz z audytem drukowalności modelu OpenSCAD i aktualizacją `README.md`.

## When to Use

Użyj tej umiejętności, gdy użytkownik:

- Przekazuje opis projektu oraz model OpenSCAD (`.scad` lub plik/fragment kodu) i prosi o przygotowanie konfiguracji do druku na QIDI Max4.
- Chce wygenerować pliki konfiguracyjne możliwe do zaimportowania do **QIDI Studio** (np. profile JSON dla procesu/filamentu lub projekt/ustawienia do `.3mf`).
- Korzysta z konfiguracji sprzętowej obejmującej **QIDI Box** (wielokolorowość/wielomateriałowość, obsługa filamentów i podpór rozpuszczalnych/interfejsowych) oraz **Polar Cooler** (aktywne chłodzenie komory/wydruku dla PLA/PETG/szybkiego druku).
- Prosi o dobór optymalnej dyszy (0.2 mm, 0.4 mm lub 0.6 mm), ocenę potencjalnych problemów w druku, propozycję alternatyw (materiał, geometria, orientacja, parametry) oraz aktualizację `README.md`.

## Steps

### 1. Analiza opisu projektu i modelu OpenSCAD

- Przeanalizuj cel projektu (element dekoracyjny, mechaniczny, obciążony termicznie, szczelny, ruchomy), wymagania wytrzymałościowe, estetyczne i tolerancje pasowania.
- Przeanalizuj kod `.scad` pod kątem geometrii:
  - Minimalne grubości ścianek i detali względem dostępnych dysz (`0.2 mm`, `0.4 mm`, `0.6 mm`).
  - Nawisy (overhangs > 45°), mosty (bridges), otwory poziome, gwinty i cienkie wysokie elementy podatne na przewrócenie lub wibracje.
  - Wymiary całkowite względem pola roboczego QIDI Max4 oraz orientację warstw względem kierunku obciążeń mechanicznych.
  - Liczbę materiałów/kolorów i możliwość użycia **QIDI Box** (np. dedykowany materiał interfejsowy dla podpór, jak PETG dla PLA lub odwrotnie, albo wielokolorowe oznaczenia).

### 2. Audyt problemów i rekomendacje alternatyw

- Zanim wygenerujesz końcowe pliki, wskaż wszelkie ryzyka mogące skomplikować wydruk (np. wypaczanie ABS/ASA, słaba adhezja, zbyt drobne detale pod dyszę 0.4/0.6 mm, zbyt długi czas druku na 0.2 mm, zatykanie przy materiałach z włóknem na dyszy 0.2 mm, konieczność podpór w trudno dostępnych miejscach).
- Zaproponuj konkretne alternatywy (lepszy filament, inna dysza, zmiana orientacji, modyfikacja w `.scad`, podział modelu na części, inne wypełnienie lub interfejs podpór).
- Dla każdej alternatywy opisz jej **konsekwencje (plusy i minusy / trade-offs)**: jak wpłynie na wytrzymałość, czas druku, jakość powierzchni, zużycie filamentu (np. wieża czyszcząca przy QIDI Box) lub obróbkę po wydruku.

### 3. Dobór sprzętu i generowanie plików do QIDI Studio

- Dobierz optymalną dyszę (`0.2 mm` dla ultra-drobnych detali/napisów, `0.4 mm` jako standardowy balans, `0.6 mm` dla wytrzymałych i szybkich elementów konstrukcyjnych).
- Uwzględnij konfigurację **QIDI Box** (przypisanie slotów, temperatury i czasy suszenia/przełączania, parametry *flush/purge* i *prime tower*, jeśli użyto wielu filamentów) oraz **Polar Cooler** (kiedy włączyć chłodzenie i z jaką mocą, aby uniknąć mięknięcia/nawisów przy PLA/PETG lub przegrzania komory, oraz kiedy je wyłączyć/ograniczyć przy ABS/ASA/PA/PC).
- Wygeneruj pliki konfiguracyjne w formacie zgodnym z importem do **QIDI Studio** (np. profile `*.json` dla ustawień procesu *process* i filamentu *filament*, bazujące na schemacie QIDI Studio/OrcaSlicer, z jawnym podaniem `inherits`, `name`, `layer_height`, `wall_loops`, `sparse_infill_density`, `sparse_infill_pattern`, `support_type`, `support_threshold_angle`, `nozzle_temperature`, `hot_plate_temp`, `chamber_temperature` itp.).
- Wyraźnie wskaż, które pliki należy zaimportować i jak je przypisać w QIDI Studio (`File -> Import -> Import Configs` lub przypisanie do obiektu/dyszy).

### 4. Aktualizacja pliku README.md

- Na końcu przygotuj kompletną aktualizację lub gotową sekcję do pliku `README.md` projektu zawierającą:
  - Wykaz użytego sprzętu (QIDI Max4, wybrana dysza `0.2 / 0.4 / 0.6 mm`, ustawienie QIDI Box, rola Polar Cooler).
  - Listę wygenerowanych plików konfiguracyjnych i krótką instrukcję ich importu do QIDI Studio.
  - Praktyczną checklistę **przed wydrukiem** (czyszczenie/odtłuszczenie płyty, dobór płyty roboczej, klej/środek adhezyjny jeśli potrzebny, suszenie filamentu, sprawdzenie ścieżki i slotów w QIDI Box).
  - Konkretne instrukcje **jak drukować** (np. dla PLA/PETG: uchylenie górnej szyby wentylacyjnej / otwarcie drzwiczek, uruchomienie **Polar Cooler**, aby uniknąć heat creep; dla ABS/ASA/PC/PA: szczelnie zamknięta komora, nagrzewanie komory, wyłączony Polar Cooler lub minimalny nawiew, wentylacja pomieszczenia).
  - Zalecenia po zakończeniu wydruku (chłodzenie stołu przed zdjęciem elementu, wygrzewanie/annealing jeśli ma sens, usuwanie podpór).

## Gotchas

- Nigdy nie rekomenduj filamentów z wypełniaczami (CF, GF, wood, glow) na dyszę **0.2 mm** (wysokie ryzyko zatkania) - zasugeruj `0.4 mm` (min.) lub `0.6 mm` (preferowane).
- Nie mieszaj wymagań termicznych komory: otwarta góra/drzwiczki i aktywny **Polar Cooler** pomagają przy PLA/TPU/PETG, ale mogą zniszczyć wydruk z ABS/ASA/PA poprzez delaminację i wypaczanie.
- Jeśli generujesz JSON dla QIDI Studio, upewnij się, że ma poprawną składnię i parametry odpowiadają konwencjom QIDI Studio / OrcaSlicer; jeśli użytkownik wymaga bezpośredniego `.3mf`, wyraźnie zaznacz, które ustawienia muszą zostać ręcznie sprawdzone po imporcie profilu lub po wyeksportowaniu geometrii STL/3MF z OpenSCAD.
- Zawsze opisuj konsekwencje każdej zaproponowanej alternatywy, nie ograniczając się do samego hasła "użyj innego materiału".