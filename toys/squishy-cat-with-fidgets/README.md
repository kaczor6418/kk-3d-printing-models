# Specyfikacja techniczna 3D (OpenSCAD): „Kotek Hybrydowy” (Compact Hybrid Squishy + Fidget Cat v2)

Dokument zawiera kompletną, samodzielną specyfikację inżynierską kompaktowej zabawki antystresowej w formie breloka do kluczy dla osoby dorosłej: **„Kotek Hybrydowy” (Squishy + Fidget Cat)** — miękki korpus z TPU 95A (`1.2 mm` ścianki na bokach, pleckach i głowie) z karbowanymi bokami, przednimi łapkami i przednim gniazdem `Ø 24.0 mm` w brzuszku na wymienny moduł fidgetowy z PETG (obrotowy dysk print-in-place lub cichy sprężysty przycisk liniowy).

---

## 1. Podsumowanie projektu i BOM

- **Nazwa:** `squishy-cat-with-fidgets` (Kotek Hybrydowy: Squishy + Fidget)
- **Grupa docelowa:** osoba dorosła (EDC brelok do kluczy / cicha zabawka biurkowa).
- **Przeznaczenie:** płaski, kieszonkowy brelok-kotek z TPU 95A z miękkimi karbowanymi bokami do ściskania oraz standardowym przednim gniazdem `Ø 24.0 mm` w brzuszku na **wymienny moduł fidgetowy z PETG** (do wyboru: obrotowy dysk print-in-place lub cichy przycisk sprężynowy typu linear plunger).
- **Mocowanie breloka:** standardowe metalowe kółko do kluczy (otwór przelotowy `Ø 4.5 mm` w niskoprofilowej kotwicy z PETG wkładanej od wewnątrz, zlicowanej z linią uszu kotka — brak uwierania w dłoń i brak ryzyka wyrwania z TPU).
- **Wymiary gabarytowe korpusu:** `50.0 mm (X) × 42.0 mm (Y) × 52.5 mm (Z)` (uszko breloka zlicowane z czubkami uszu `Z = 52.5 mm`).
- **Rekomendowana dysza:** `0.4 mm` (`0.20 mm` dla TPU 95A, `0.16 mm` dla modułów fidget i wkładek z PETG/PLA).
- **Konstrukcja bez podpór:** wszystkie nawisy zewnętrzne i wewnętrzne zaprojektowane pod kątem `≤ 45°`, w poziomych otworach subtelny profil „łezki”, a 3-ramienna sprężyna przycisku drukowana płasko na stole `Z = 0`.

### Lista elementów (BOM)

| ID | Nazwa części | Ilość | Materiał | Funkcja / Opis |
| :--- | :--- | :---: | :--- | :--- |
| `M2-1` | `cat_hybrid_body` | 1 szt. | **TPU 95A** | Miękki korpus (`1.2 mm` boki/plecki/głowa) z żebrami bocznymi, łapkami i wzmocnioną tuleją gniazda `Ø 24.0 mm` |
| `M2-2A` | `fidget_spinner_dial` | 1 szt. (opcja A) | **PETG** | Jednoczęściowy (print-in-place) obrotowy dysk pod kciuk (łożyskowanie V-groove) |
| `M2-2B` | `fidget_clicker_body` + `fidget_clicker_cap` | 1 kpl. (opcja B) | **PETG** (+ PLA) | Dwuczęściowy cichy przycisk sprężynowy (płaska 3-ramienna sprężyna spiralna na `Z=0` + fakturowana nakładka) |
| `C1` | `keyring_anchor` | 1 szt. | **PETG** | Niskoprofilowa kotwica breloka typu „T” wkładana od wewnątrz |
| `C2` | `cat_eye` | 2 szt. | **PLA / PETG** | Wciskane oczko z kołnierzem retencyjnym („grzybek”) |
| `C3` | `cat_nose` | 1 szt. | **PLA / PETG** | Wciskany nosek trójkątny z kołnierzem retencyjnym |

---

## 2. Układ współrzędnych i orientacja

- **Punkt `[0, 0, 0]`:** środek geometryczny podstawy korpusu na stole roboczym (`Z = 0`).
- **Oś `X`:** szerokość (`-25.0 mm` do `+25.0 mm`), symetria względem `X = 0`.
- **Oś `Y`:** głębokość (`-21.0 mm` przód: pyszczek i brzuszek z fidgetem, do `+21.0 mm` tył: plecki).
- **Oś `Z`:** wysokość (`0.0 mm` podstawa do `+52.5 mm` czubki uszu i szczyt uszka breloka).
- **Orientacja części na stole (`Z = 0`):**
  - `cat_hybrid_body`: stoi pionowo na płaskiej podstawie `Z = 0` (bez podpór).
  - `fidget_spinner_dial`: leży płasko osią obrotu wzdłuż `+Z` (`Z = 0` strona wewnętrzna, `Z = 8.5 mm` strona kciuka).
  - `fidget_clicker_body`: leży płasko na stole (`Z = 0` to 3-ramienna sprężyna spiralna i tył obudowy — 100% bez podpór).
  - `fidget_clicker_cap`: leży płaskim czołem na `Z = 0`, a trzpień wciskowy rośnie w `+Z` (bez podpór).
  - `keyring_anchor`: leży płasko na boku (`Z = 0` to jedna z płaskich ścian kotwicy — warstwy biegną wzdłuż obrysu otworu na kółko).
  - `cat_eye` i `cat_nose`: oś symetrii wzdłuż `+Z`, płaski czubek grzybka kotwiącego na `Z = 0`.

---

## 3. Parametry globalne (zmienne OpenSCAD)

```text
// --- Korpus Kotek Hybrydowy (TPU 95A) ---
hyb_w                = 50.0;  // maksymalna szerokość tułowia (X) [mm]
hyb_d                = 42.0;  // maksymalna głębokość tułowia (Y) [mm]
hyb_head_z_top       = 46.0;  // wysokość korony głowy bez uszu (Z) [mm]
hyb_total_h          = 52.5;  // wysokość całkowita z pełniejszymi uszami (Z) [mm]
hyb_wall_t           = 1.2;   // miękka ścianka TPU na bokach, pleckach i głowie (3 obrysy 0.4 mm) [mm]
hyb_face_wall_t      = 1.6;   // lokalne wzmocnienie przodu twarzy pod oczka i nosek [mm]
hyb_crown_t          = 2.0;   // wzmocniona ścianka pod kotwicą breloka [mm]
belly_flat_y         = -20.5; // przednia płaszczyzna brzuszka pod moduł fidget [mm]
ear_tip_r            = 2.5;   // pełniejsze, obłe czubki uszu [mm]
vent_hole_d          = 1.8;   // dolny otwór odpowietrzający komorę powietrzną [mm]

// --- Gniazdo brzuszne i moduły fidget (PETG / PLA) ---
belly_slot_z         = 15.5;  // wysokość osi gniazda fidgetowego [mm]
belly_slot_d         = 24.0;  // średnica otworu przedniego w TPU [mm]
belly_groove_d       = 26.8;  // średnica wewnętrznego rowka retencyjnego [mm]
belly_bezel_d        = 30.8;  // zewnętrzna średnica wzmocnionej tulei TPU wokół gniazda (360°) [mm]
belly_bezel_fillet   = 1.2;   // zaokrąglenie/faza przedniej krawędzi obłego kołnierza [mm]
belly_groove_depth1  = 2.0;   // początek rowka od czoła gniazda [mm]
belly_groove_depth2  = 4.5;   // koniec rowka od czoła gniazda [mm]
fidget_clearance_tpu = 0.20;  // luz promieniowy modułu fidget w gnieździe TPU [mm]
fidget_module_thick  = 8.5;   // całkowita grubość modułu fidgetowego [mm]

pip_clearance        = 0.30;  // luz print-in-place (XY i Z) w obrotowym dysku [mm]
spring_thick         = 1.0;   // grubość ramion sprężyny w przycisku PETG [mm]
spring_width         = 1.8;   // wysokość (w osi Z) ramion sprężyny na Z=0 [mm]
clicker_travel       = 2.0;   // skok roboczy przycisku (ugięcie w głąb komory kotka) [mm]
clicker_cap_clearance = 0.10; // ciasny wcisk trzpienia nakładki w piastę [mm]

// --- Kotwica breloka (PETG) ---
keyring_hole_d       = 4.5;   // średnica otworu na kółko metalowe [mm]
keyring_ring_wall    = 2.0;   // ścianka wokół otworu kółka (PETG 100% wypełnienia) [mm]
keyring_ear_w        = 8.5;   // szerokość uszka (= keyring_hole_d + 2*keyring_ring_wall) [mm]
keyring_ear_center_z = 2.25;  // środek otworu nad szyjką (szczyt zlicowany z linią uszu) [mm]
keyring_thick        = 3.2;   // grubość szyjki i uszka [mm]
keyring_neck_w       = 6.0;   // szerokość szyjki przechodzącej przez TPU [mm]
keyring_neck_h       = 2.2;   // wysokość szyjki (= hyb_crown_t + 0.2 mm) [mm]
keyring_bar_w        = 12.0;  // szerokość wewnętrznej poprzeczki kotwiącej [mm]
keyring_bar_h        = 3.0;   // wysokość poprzeczki kotwiącej [mm]
keyring_bar_thick    = 4.6;   // grubość poprzeczki kotwiącej [mm]
tpu_slot_clearance   = 0.10;  // luz na stronę w otworze TPU pod szyjkę PETG [mm]

// --- Oczy i nosek (PLA / PETG) ---
eye_pos_x            = 8.5;   // rozstaw oczu od osi symetrii [mm]
eye_pos_z            = 38.0;  // wysokość oczu na głowie [mm]
eye_cap_d            = 6.5;   // średnica zewnętrzna kopułki oka [mm]
eye_cap_h            = 2.0;   // wysokość wystawania kopułki oka [mm]
eye_neck_d           = 4.0;   // średnica szyjki oka [mm]
eye_neck_h           = 1.7;   // długość szyjki oka [mm]
eye_barb_d           = 5.4;   // średnica kołnierza kotwiącego („grzybka”) oka [mm]
eye_barb_h           = 1.8;   // wysokość kołnierza kotwiącego oka [mm]

nose_pos_z           = 33.8;  // wysokość noska [mm]
nose_w               = 5.5;   // szerokość trójkątnego noska [mm]
nose_h               = 4.2;   // wysokość trójkątnego noska [mm]
nose_cap_h           = 1.5;   // wystawanie noska przed korpus [mm]
nose_fillet_r        = 1.0;   // promień zaokrąglenia naroży noska [mm]
nose_neck_d          = 3.2;   // średnica szyjki noska [mm]
nose_neck_h          = 1.7;   // długość szyjki noska [mm]
nose_barb_d          = 4.4;   // średnica kołnierza kotwiącego noska [mm]
nose_barb_h          = 1.6;   // wysokość kołnierza kotwiącego noska [mm]
```

---

## 4. Szczegółowy opis geometrii każdej części (CSG)

### A. Korpus hybrydowy `cat_hybrid_body` (TPU 95A)

1. **Zewnętrzna bryła siedzącego kotka (`union`):**
   - **Tułów (`Z = 0.0–31.0 mm`):** złożenie płynnych sekcji `hull()`:
     - podstawa (`Z = 0.0 mm`): zaokrąglony prostokąt `36.0 × 30.0 mm` (`R = 12.0 mm`),
     - najszerszy przekrój (`Z = 8.0–22.0 mm`): zaokrąglony prostokąt `50.0 × 42.0 mm` (`R = 17.0 mm`, przyrost `7.0 mm` na `8.0 mm` wysokości → kąt nawisu `41.2° < 45°`),
     - przewężenie szyi (`Z = 31.0 mm`): zaokrąglony prostokąt `40.0 × 34.0 mm` (`R = 14.0 mm`).
   - **Obły kołnierz gniazda brzusznego + przednie łapki (zamiast kanciastej podstawki):**
     - Wzmocniony pierścień/tuleja `Ø 30.8 mm` w osi `[0, belly_flat_y, 15.5]` z miękkim zaokrągleniem/fazą przedniej krawędzi `1.2 mm` (wygląd miękkiego „brzuszka-kieszonki”), płynnie wtopiony w tułów bez ostrych płaskich trójkątów.
     - Po obu stronach u dołu kołnierza (`X = ±12.5 mm`, `Y = -18.5 mm`, `Z = 0.0..7.5 mm`) **dwie obłe przednie łapki siedzącego kotka** oparte płasko na stole `Z = 0` (elipsoidy `4.8 × 4.5 × 3.8 mm` ścięte na `Z = 0`, z dwoma pionowymi rowkami paluszków `R = 0.45 mm`), które jednocześnie naturalnie podpierają dolną część kołnierza bez żadnych podpór.
   - **Głowa (`Z = 28.0–46.0 mm`):** płynne `hull()` z szyi do spłaszczonej elipsoidy `46.0 × 38.0 × 21.0 mm` (środek `[0, 0, 36.5]`, płaska korona na `Z = 46.0 mm`).
   - **Pełniejsze uszy (2×, `Z = 41.5–52.5 mm`):** `hull()` sfer `translate([±11.8, -1.5, 41.5]) scale([1.0, 0.78, 1.0]) sphere(r=5.8)` oraz `translate([±14.0, -1.5, 50.0]) sphere(r=2.5)` (`Z_max = 52.5 mm`), z przednim wgłębieniem małżowiny o głębokości `1.5 mm`.
   - **Mały ogonek na pleckach (`+Y`):** wypukły wałek `R = 2.6 mm` zawinięty w kształt litery „J” (`Z = 7.0..16.5 mm`, kąt wzniosu `≤ 45°`).
2. **Boczne żebra ugniatające (po 3 na stronę, `difference`):**
   - Poziome zaokrąglone rowki na lewym i prawym boku (`X = ±25.0 mm`), na wysokościach `Z = 11.5, 16.0, 20.5 mm`, promień `R = 1.4 mm`, głębokość wcięcia `0.7 mm` (przy ściance `1.2 mm` zachowują elastyczne przetłoczenia bez ryzyka przetarcia).
3. **Wewnętrzna komora powietrzna (`difference`):**
   - Ścianka główna `hyb_wall_t = 1.2 mm` (3 obrysy — bardzo miękkie boki, plecki i głowa!),
   - Lokalne wzmocnienie przedniej ścianki twarzy (`hyb_face_wall_t = 1.6 mm` pod oczka i nosek) oraz pełna wzmocniona tuleja 360° (`Ø 30.8 mm`, głębokość `6.5 mm` od czoła `Y = -20.5 mm`) wokół gniazda brzusznego, aby sztywny moduł fidget trzymał się pewnie podczas ściskania boków.
   - Górne sklepienie komory zwężane stożkowo pod kątem `≤ 42°` do płaskiego sufitu na `Z = 44.0 mm` (`hyb_crown_t = 2.0 mm` pod kotwicą breloka).
   - **Otwór odpowietrzający:** walec przelotowy `Ø 1.8 mm` w podstawie `[0, 4.0, 0]`.
4. **Gniazdo brzuszne na moduł fidget (`difference` wzdłuż osi `Y`, oś w `[0, 0, 15.5]`):**
   - Otwór przedni: cylinder `Ø 24.0 mm` przelotowy do komory (umożliwia montaż kotwicy breloka od środka przed włożeniem modułu fidget), z subtelnym daszkiem teardrop (`top_cap_h = 0.8 mm`).
   - Wewnętrzny rowek retencyjny: cylinder `Ø 26.8 mm` na głębokości `2.0–4.5 mm` od czoła `Y = -20.5 mm` (`top_cap_h = 0.8 mm`).
5. **Pozostałe gniazda (`difference`):**
   - **Gniazdo kotwicy breloka (`[0, 0, 44.0–46.0]`):** prostopadłościan przelotowy `6.2 mm (X) × 3.4 mm (Y)`.
   - **Gniazda oczu (2×):** walce przelotowe `Ø 4.0 mm` wzdłuż `-Y`, środki w `[±8.5, 0, 38.0]` (subtelny teardrop `0.8 mm`).
   - **Gniazdo noska (1×):** walec przelotowy `Ø 3.2 mm` wzdłuż `-Y`, środek w `[0.0, 0, 33.8]` (subtelny teardrop `0.7 mm`).

### B. Moduł Fidget A: Obrotowy Dysk Print-in-Place `fidget_spinner_dial` (PETG)

Drukowany w całości na płasko (oś obrotu wzdłuż `Z`, całkowita wysokość `8.5 mm`).

1. **Pierścień zewnętrzny (stator):**
   - Średnica zewnętrzna bazowa: `Ø 23.6 mm` (`Z = 0.0–8.5 mm`).
   - Zewnętrzny kołnierz zatrzaskowy (wchodzi w rowek TPU): `Ø 26.4 mm` na `Z = 4.3–6.5 mm` (`h = 2.2 mm`), z dolnym stożkiem prowadzącym `45°` (`Z = 2.9–4.3 mm`, `Ø 23.6` → `Ø 26.4 mm`) dla druku bez podpór i łatwego wciskania w TPU.
   - **Wewnętrzny profil łożyskowania V-groove (`rotate_extrude`):**
     - `Z = 0.0–1.5 mm`: średnica wewnętrzna `Ø 18.6 mm`,
     - `Z = 1.5–4.25 mm`: zwężenie stożkowe `45°` do `Ø 15.85 mm` (wierzchołek „V”),
     - `Z = 4.25–7.0 mm`: rozszerzenie stożkowe `45°` do `Ø 18.6 mm`,
     - `Z = 7.0–8.5 mm`: średnica wewnętrzna `Ø 18.6 mm`.
2. **Dysk wewnętrzny (rotor pod kciuk):**
   - **Zewnętrzny profil współpracujący z luzem `pip_clearance = 0.30 mm` na stronę (radialnie i osiowo):** dokładnie równoległy offset `0.30 mm` od profilu statora (`Ø 18.0 mm` → `Ø 15.25 mm` → `Ø 18.0 mm`).
   - **Tekstura pod kciuk (na górnej powierzchni `Z = 8.5 mm`):** wklęsłe zagłębienie centralne (`sphere(r=18.0)` wcięte na `1.0 mm`) oraz 12 promieniowych karbów chwytnych (`R = 0.45 mm`, wysokość `0.65 mm`).

### C. Moduł Fidget B: Cichy Przycisk Sprężynowy `fidget_clicker` (PETG + PLA)

Dwuczęściowy cichy przycisk typu **linear plunger** (pasujący do tego samego gniazda `Ø 24.0 mm`, całkowita wysokość po złożeniu `8.5 mm`).

1. **Korpus ze sprężyną `fidget_clicker_body` (wymagany PETG ze względu na sprężystość):**
   - Pierścień zewnętrzny: identyczny profil zatrzaskowy jak w Module A (`Ø 23.6 mm`, kołnierz `Ø 26.4 mm` z fazą `45°`, wysokość `7.5 mm`), średnica wewnętrzna `Ø 19.2 mm`.
   - **3-ramienna sprężyna spiralna płasko na stole `Z = 0.0–1.8 mm` (100% bez podpór!):**
     - Centralna piasta `Ø 6.4 mm` (`Z = 0.0–6.2 mm`, z otworem wciskowym `Ø 3.6 mm` o głębokości `3.5 mm` od góry),
     - 3 symetryczne ramiona spiralne (co `120°`, grubość `spring_thick = 1.0 mm`, wysokość `spring_width = 1.8 mm`, łuk `135°`) łączące piastę ze ścianką pierścienia.
     - Po zamontowaniu w brzuszku kotka sprężyna ma za sobą pustą komorę powietrzną i swobodnie ugina się do wewnątrz; wewnętrzny pierścień zderzakowy w obudowie (`Ø 16.0 mm` na `Z = 3.3–4.5 mm`) ogranicza skok nakładki do `2.0 mm`.
2. **Nakładka przycisku `fidget_clicker_cap` (PLA lub PETG):**
   - Drukowana płaskim czołem na `Z = 0` i trzpieniem w `+Z` (zero podpór).
   - Kopułka pod kciuk: średnica `Ø 17.6 mm` (luz `0.8 mm` na stronę w pierścieniu `Ø 19.2 mm`), grubość `2.0 mm` z dolną fazą `0.5 mm × 45°`.
   - **Faktura sensoryczna na czole (`Z = 0`):** 2 koncentryczne rowki prowadzące pod kciuk (`Ø 12.5 mm` i `Ø 7.5 mm`, szerokość `0.9 mm`, głębokość `0.45 mm` — drukują się czystym krótkim mostkiem bez podpór i natychmiast centrują kciuk bez patrzenia).
   - Trzpień wciskowy: walec `Ø 3.4 mm` (luz `0.10 mm` na stronę — ciasny wcisk w piastę `Ø 3.6 mm`), długość `3.2 mm`, z fazą prowadzącą `0.5 mm × 45°`.

### D. Kotwica breloka `keyring_anchor` (PETG), Oczy `cat_eye` (2×) i Nosek `cat_nose` (1×)

- **Pełna unifikacja wymiarowa z Modelem 1 (`squishi-cat`):**
  - `keyring_anchor`: poprzeczka `12.0 × 3.0 × 4.6 mm` (fazy `0.8 mm`), szyjka `6.0 × 2.2 × 3.2 mm`, niskoprofilowe uszko `8.5 mm` z otworem `Ø 4.5 mm` (fazy `0.4 mm`, szczyt zlicowany z uszami kotka).
  - `cat_eye` (2×): grzybek `Ø 3.2 → 5.4 mm` (`h = 1.8 mm`, stożek `45°`), szyjka `Ø 4.0 mm` (`h = 1.7 mm`), kopułka `Ø 6.5 mm` (`h = 2.0 mm`).
  - `cat_nose` (1×): grzybek `Ø 2.6 → 4.4 mm` (`h = 1.6 mm`, stożek `45°`), szyjka `Ø 3.2 mm` (`h = 1.7 mm`), zaokrąglony trójkąt `5.5 × 4.2 mm` (`R = 1.0 mm`, `h = 1.5 mm`, faza górna `0.45 mm`).

---

## 5. Połączenia, tolerancje i kolejność montażu

| Połączenie | Typ pasowania | Wymiar gniazda (TPU / PETG) | Wymiar elementu | Luz na stronę | Uwagi |
| :--- | :--- | :--- | :--- | :---: | :--- |
| `keyring_anchor` ↔ Korpus TPU | Wkładane od wewnątrz | `6.2 × 3.4 mm` | `6.0 × 3.2 mm` | `0.10 mm` | Poprzeczka `12.0 × 4.6 mm` blokuje wyrwanie |
| `cat_eye` ↔ Korpus TPU | Wcisk z kołnierzem | `Ø 4.0 mm` | szyjka `Ø 4.0 mm`, grzybek `Ø 5.4 mm` | `0.00 mm` | TPU rozciąga się i zamyka za grzybkiem |
| `cat_nose` ↔ Korpus TPU | Wcisk z kołnierzem | `Ø 3.2 mm` | szyjka `Ø 3.2 mm`, grzybek `Ø 4.4 mm` | `0.00 mm` | Jak wyżej |
| Moduł Fidget ↔ Korpus TPU | Zatrzask w rowku | otwór `Ø 24.0`, rowek `Ø 26.8` | baza `Ø 23.6`, kołnierz `Ø 26.4` | `0.20 mm` | Pewne trzymanie w tulei 360° + wymiana bez narzędzi |
| Rotor ↔ Stator (Moduł A) | Print-in-place | V-groove wewnętrzny | V-groove zewnętrzny | `0.30 mm` | Luźny obrót po rozruszaniu bez zlewania warstw |
| Nakładka ↔ Piasta (Moduł B) | Wcisk sztywny | otwór `Ø 3.6 mm` | trzpień `Ø 3.4 mm` | `0.10 mm` | Opcjonalnie kropla kleju CA, jeśli zbyt luźno |

### Kolejność montażu (bez użycia kleju)
1. **Kotwica breloka (`C1`):** włożyć od wewnątrz przez brzuszny otwór `Ø 24.0 mm` i przecisnąć uszko przez górną szczelinę w głowie kotka.
2. **Oczy (`C2`) i nosek (`C3`):** wcisnąć od zewnątrz stożkowym grzybkiem w gniazda na pyszczku (w razie potrzeby docisnąć palcem od wewnątrz przez otwór `Ø 24.0 mm`).
3. **Moduł fidget:** wcisnąć wybrany moduł (`M2-2A` lub złożony `M2-2B`) w przedni otwór `Ø 24.0 mm`, aż kołnierz zaskoczy w rowku retencyjnym TPU.
4. **Kółko do kluczy:** przełożyć standardowe metalowe kółko przez otwór `Ø 4.5 mm` w kotwicy PETG.

---

## 6. Zalecenia drukowe (QIDI Max4 / dysza 0.4 mm)

- **Korpus TPU 95A (`cat_hybrid_body`):**
  - **Ścianki (obrysy):** `3` obrysy przy szerokości ścieżki `0.40 mm` (= miękkie, sprężyste ścianki `1.2 mm` na bokach, pleckach i głowie przy pełnej, sztywniejszej tulei wokół gniazda fidgetowego).
  - **Wypełnienie:** `0%` (komora powietrzna zaprojektowana w geometrii — miękkie ugięcie boków); opcjonalnie `5% Gyroid`, jeśli użytkownik woli twardszy powrót.
  - **Podpory:** wyłączone (wszystkie kąty `≤ 45°`, poziome otwory z profilem teardrop).
  - **Prędkość i retrakcja:** wolny druk `30–40 mm/s`, minimalna retrakcja (`0.4–0.8 mm`), włączone „avoid crossing perimeters”.
- **Kotwica breloka (`keyring_anchor`) i moduły fidget (`M2-2A`, `M2-2B`) z PETG:**
  - **Ścianki:** `3–4` obrysy, wypełnienie `100%` dla kotwicy i ramion sprężyny przycisku, `20%` dla pierścienia obudowy.
  - **Wysokość warstwy:** `0.16 mm` (kluczowe dla płynności łożyskowania V-groove w Module A i równej pracy sprężyny w Module B).
  - **Chłodzenie:** umiarkowane (`30–50%`) dla dobrej adhezji międzywarstwowej sprężyny i uszka breloka.
- **Nakładka przycisku, oczy i nosek (PLA lub PETG):**
  - **Wysokość warstwy:** `0.12–0.16 mm`, `3` obrysy, `15–20%` wypełnienia.
- **Bezpieczeństwo i ergonomia:** zaokrąglona krawędź ramki brzusznej (`1.2 mm`), obłe łapki i uszy (`R = 2.5 mm`), brak ostrych krawędzi haczących o kieszeń.

---

## 7. Konfiguracja QIDI Studio (QIDI Max4 + QIDI Box + Polar Cooler)

Poniższa konfiguracja została przygotowana pod **QIDI Max4 (X-Max 4)** z dyszą **0.4 mm**, **QIDI Box** oraz **Polar Cooler** dla Twoich 3 filamentów:
- **GEEETECH TPU 1.75 mm (95A)** — korpus główny (`cat_hybrid_body`, a także `cat_loaf_body` z projektu `squishi-cat`),
- **JAYO Rapid Matte PETG High Speed 1.75 mm** — kotwica breloka (`keyring_anchor`), obrotowy dysk (`fidget_spinner_dial`), korpus sprężynowy przycisku (`fidget_clicker_body`),
- **GIANTARM PLA 1.75 mm** — drobne wkładki (`cat_eye`, `cat_nose`, `fidget_clicker_cap`, a także `sensory_pad_insert` z projektu `squishi-cat`).

### Wygenerowane pliki konfiguracyjne (`profiles/`)

| Plik | Typ w QIDI Studio | Zastosowanie |
| :--- | :--- | :--- |
| `profiles/GEEETECH_TPU_95A_XMax4_04.json` | Filament | Korpus główny z TPU 95A (`225 °C`, stół `45 °C`, maks. `3.2 mm³/s`, `Z-hop = 0`, retrakcja `0.6 mm`) |
| `profiles/JAYO_Rapid_Matte_PETG_XMax4_04.json` | Filament | Kotwica i moduły fidget z PETG (`235 °C`, stół `75 °C`, nawiew `40–70%`) |
| `profiles/GIANTARM_PLA_XMax4_04.json` | Filament | Oczy, nosek, nakładka przycisku z PLA (`210 °C`, stół `55 °C`, nawiew `80–100%`) |
| `profiles/0.20mm_Squishy_Cat_TPU_XMax4_04.json` | Proces | Korpus TPU: warstwa `0.20 mm`, `3` obrysy (`1.2 mm`), wypełnienie `0%`, `35–40 mm/s`, bez podpór |
| `profiles/0.16mm_Fidget_PETG_Precision_XMax4_04.json` | Proces | Moduły fidget i kotwica: warstwa `0.16 mm`, `4` obrysy (Arachne), `25% Gyroid`, szew `aligned`, bez podpór |
| `profiles/0.12mm_Small_Inserts_PLA_XMax4_04.json` | Proces | Drobne detale PLA: warstwa `0.12 mm`, `3` obrysy, **brim `4 mm`** (kluczowy dla oczek i noska!), bez podpór |

### Import do QIDI Studio
1. Otwórz **QIDI Studio** i wybierz drukarkę **`X-Max 4 0.4 nozzle`**.
2. Przejdź do **`File → Import → Import Configs...`** i zaznacz wszystkie 6 plików `.json` z katalogu `profiles/`.
3. Wyeksportuj osobne pliki STL z OpenSCAD (zmieniając `render_mode`) i drukuj w **3 osobnych stołach (3 plate'ach)** wg materiału:
   - **Plate 1 (TPU 95A — szpula zewnętrzna):** `body` → proces `0.20mm Squishy Cat TPU 95A` + filament `GEEETECH TPU 95A`.
   - **Plate 2 (PETG — QIDI Box):** `keyring_anchor` + `fidget_spinner` + `fidget_clicker_body` → proces `0.16mm Fidget PETG Precision` + filament `JAYO Rapid Matte PETG`.
   - **Plate 3 (PLA — QIDI Box):** `eye` (2×) + `nose` + `fidget_clicker_cap` → proces `0.12mm Small Inserts PLA` + filament `GIANTARM PLA`.

> **KRYTYCZNA UWAGA (QIDI Box vs TPU 95A):**
> **NIE ładuj GEEETECH TPU 95A do QIDI Box!** Elastyczny TPU zagina się i blokuje w długich rurkach PTFE oraz mechanizmie podajnika QIDI Box. Korpus z TPU drukuj **wyłącznie z zewnętrznego uchwytu szpuli (External Spool)** z jak najkrótszą, luźną ścieżką podania prosto do ekstrudera Direct Drive. **QIDI Box** wykorzystaj dla **JAYO Rapid Matte PETG** i **GIANTARM PLA** (możesz w nich wygodnie trzymać różne kolory oczek/noska/nakładki).

### Checklista przed wydrukiem
- [ ] **Dysza:** zamontowana i czysta dysza **`0.4 mm`**.
- [ ] **Suszenie filamentów (bardzo ważne!):**
  - **GEEETECH TPU 95A:** `50 °C` przez `4–6 h` (wilgotny TPU bąbelkuje, nitkuje w gniazdach i osłabia szczelność ścianek `1.2 mm`).
  - **JAYO Rapid Matte PETG:** `55–60 °C` przez `6–8 h` (wilgotny PETG nitkuje i potrafi skleić luz `0.30 mm` w obrotowym dysku V-groove!).
  - **GIANTARM PLA:** opcjonalnie `45 °C` przez `4 h`, jeśli szpula leżała długo otwarta.
- [ ] **Płyta robocza:** teksturowana płyta PEI dokładnie umyta ciepłą wodą z płynem do naczyń i odtłuszczona IPA.
  - **Pod TPU 95A:** zalecana cienka warstwa **kleju w sztyfcie (PVA)** jako *warstwa rozdzielająca* — TPU potrafi skleić się z czystym PEI zbyt mocno i rozerwać przy odrywaniu!
  - **Pod PETG i PLA:** czysta płyta PEI (dla PETG również można dać mikro-warstwę kleju dla łatwiejszego zdejmowania).

### Jak drukować na QIDI Max4 (komora i Polar Cooler)
- **Wszystkie 3 materiały (TPU 95A, PETG, PLA) wymagają chłodnej komory:**
  - **Górna pokrywa / drzwiczki:** **uchylone lub zdjęte** (zapobiega *heat creep* i zatykaniu miękkiego TPU/PLA w ekstruderze).
  - **Polar Cooler:** **WŁĄCZONY** (aktywnie utrzymuje niską temperaturę komory i poprawia jakość nawisów `45°` w dysku V-groove oraz gładkość kopułek oczu).
  - **Grzanie komory (`chamber_temperatures`):** **WYŁĄCZONE (`0 °C`)**.

### Po zakończeniu wydruku
- **Chłodzenie stołu:** odczekaj, aż płyta PEI ostygnie poniżej `30 °C` — elementy z PLA i PETG same odskoczą, a korpus z TPU bezpiecznie odkleisz bez rozciągania podstawy.
- **Rozruszanie Modułu A (`fidget_spinner`):** po zdjęciu ze stołu chwyć pierścień zewnętrzny i zdecydowanym ruchem kciuka przekręć wewnętrzny dysk, aby zerwać ewentualne mikro-nitki w rowku V-groove.
- **Brim z oczek i noska:** ostrożnie odłam/odetnij `4 mm` brim z czubków grzybków (`cat_eye`, `cat_nose`) nożykiem, żeby grzybek gładko wszedł w otwór TPU.
