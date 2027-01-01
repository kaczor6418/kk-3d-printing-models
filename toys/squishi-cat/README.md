# Specyfikacja techniczna 3D (OpenSCAD): „Kotek Pączek” (Compact Chibi Loaf Squishy Cat)

Dokument zawiera kompletną, samodzielną specyfikację inżynierską kompaktowej zabawki antystresowej w formie breloka do kluczy dla osoby dorosłej: **„Kotek Pączek” (Chibi Loaf Squishy Cat)** — klasyczny squishy z TPU 95A z komorą powietrzną i dolną płytką sensoryczną „poduszeczka łapki” z PLA/PETG.

---

## 1. Podsumowanie projektu i BOM

- **Nazwa:** `squishy-cat-loaf` (Kotek Pączek)
- **Grupa docelowa:** osoba dorosła (EDC brelok do kluczy / zabawka biurkowa).
- **Przeznaczenie:** kompaktowy brelok-gniotek do ugniatania w dłoni z pneumatyczną komorą powietrzną i dolną płytką sensoryczną pod kciuk.
- **Mocowanie breloka:** standardowe metalowe kółko do kluczy (otwór przelotowy `Ø 4.5 mm` w sztywnej kotwicy z PETG, wkładanej od wewnątrz korpusu — brak ryzyka wyrwania lub rozciągnięcia TPU).
- **Wymiary gabarytowe korpusu:** `48.0 mm (X) × 54.0 mm (Y) × 42.5 mm (Z)` (uszko breloka zlicowane z linią uszu kotka — brak wystających sztywnych elementów uwierających w dłoń).
- **Rekomendowana dysza:** `0.4 mm` (`0.20 mm` dla TPU 95A, `0.12–0.16 mm` dla wkładek z PETG/PLA).
- **Konstrukcja bez podpór:** wszystkie nawisy zewnętrzne i wewnętrzne zaprojektowane pod kątem `≤ 45°`.

### Lista elementów (BOM)

| ID | Nazwa części | Ilość | Materiał | Funkcja / Opis |
| :--- | :--- | :---: | :--- | :--- |
| `M1-1` | `cat_loaf_body` | 1 szt. | **TPU 95A** | Miękki korpus kotka z wewnętrzną komorą powietrzną i gniazdami |
| `M1-2` | `sensory_pad_insert` | 1 szt. | **PLA / PETG** | Dolna płytka zatrzaskowa z motywem poduszeczek łapki i odpowietrznikiem |
| `C1` | `keyring_anchor` | 1 szt. | **PETG** | Sztywna kotwica breloka typu „T” wkładana od wewnątrz |
| `C2` | `cat_eye` | 2 szt. | **PLA / PETG** | Wciskane oczko z kołnierzem retencyjnym („grzybek”) |
| `C3` | `cat_nose` | 1 szt. | **PLA / PETG** | Wciskany nosek trójkątny z kołnierzem retencyjnym |

---

## 2. Układ współrzędnych i orientacja

- **Punkt `[0, 0, 0]`:** środek geometryczny płaskiej podstawy korpusu leżącej na stole roboczym (`Z = 0`).
- **Oś `X`:** szerokość kotka (`-24.0 mm` lewy bok do `+24.0 mm` prawy bok), płaszczyzna symetrii `X = 0`.
- **Oś `Y`:** długość kotka (`-27.0 mm` pyszczek/przód do `+27.0 mm` tył/ogonek).
- **Oś `Z`:** wysokość (`0.0 mm` stół do `+44.0 mm` czubki uszu).
- **Orientacja części na stole (`Z = 0`):**
  - `cat_loaf_body`: stoi normalnie na płaskiej podstawie `Z = 0` (bez podpór).
  - `sensory_pad_insert`: drukowana płaską stroną wewnętrzną na `Z = 0`, stroną z motywem łapki skierowaną w `+Z` dla idealnego zaokrąglenia poduszeczek (wewnętrzny kołnierz z fazą `45°`).
  - `keyring_anchor`: leży płasko na stole (`Z = 0` to jedna z płaskich ścian bocznych kotwicy — warstwy biegną wzdłuż obrysu otworu na kółko, co maksymalizuje wytrzymałość na rozrywanie).
  - `cat_eye` i `cat_nose`: oś symetrii wzdłuż `+Z`, kopułka oka/noska na górze, spłaszczony czubek grzybka kotwiącego na `Z = 0`.

---

## 3. Parametry globalne (zmienne OpenSCAD)

```text
// --- Korpus Kotek Pączek „Mochi” (TPU 95A) ---
loaf_w               = 48.0;  // szerokość całkowita korpusu (X) [mm]
loaf_d               = 54.0;  // długość całkowita korpusu (Y) [mm]
loaf_dome_h          = 36.0;  // wysokość korpusu bez uszu (Z) [mm]
loaf_total_h         = 42.5;  // wysokość całkowita z pełniejszymi uszami (Z) [mm]
loaf_wall_t          = 1.2;   // grubość ścianki bocznej TPU (3 obrysy 0.4 mm -> miękki gniotek) [mm]
loaf_face_wall_t     = 1.6;   // lokalne wzmocnienie przedniej ścianki pod oczka i nosek [mm]
loaf_crown_t         = 2.0;   // wzmocniona grubość ścianki pod kotwicą breloka [mm]

mochi_bulge_z        = 12.0;  // wysokość maksymalnego obwodu profilu mochi [mm]
mochi_crown_r        = 7.5;   // promień płaskiej korony w osi X [mm]
ear_tip_r            = 2.5;   // pełniejsze, obłe czubki uszu [mm]

// --- Płytka sensoryczna i odpowietrznik ---
pad_slot_d           = 24.0;  // średnica otworu dolnego w TPU [mm]
pad_groove_d         = 26.8;  // średnica wewnętrznego rowka retencyjnego w TPU [mm]
pad_groove_z_min     = 2.0;   // dolna wysokość rowka retencyjnego [mm]
pad_groove_z_max     = 4.2;   // górna wysokość rowka retencyjnego [mm]
pad_insert_clearance = 0.20;  // luz promieniowy płytki w gnieździe TPU [mm]
vent_hole_d          = 1.6;   // mniejszy otwór odpowietrzający dla efektu „slow-rise” [mm]

// --- Kotwica breloka (PETG) ---
keyring_hole_d       = 4.5;   // średnica otworu na kółko metalowe [mm]
keyring_ring_wall    = 2.0;   // ścianka wokół otworu kółka (PETG 100% wypełnienia) [mm]
keyring_ear_w        = 8.5;   // szerokość uszka (= keyring_hole_d + 2*keyring_ring_wall) [mm]
keyring_ear_center_z = 2.25;  // środek otworu nad szyjką (szczyt zlicowany z linią uszu) [mm]
keyring_thick        = 3.2;   // grubość szyjki i uszka [mm]
keyring_neck_w       = 6.0;   // szerokość szyjki przechodzącej przez TPU [mm]
keyring_neck_h       = 2.2;   // wysokość szyjki (= grubość ścianki korony TPU + 0.2 mm) [mm]
keyring_bar_w        = 12.0;  // szerokość wewnętrznej poprzeczki kotwiącej [mm]
keyring_bar_h        = 3.0;   // wysokość poprzeczki kotwiącej [mm]
keyring_bar_thick    = 4.6;   // grubość poprzeczki kotwiącej [mm]
tpu_slot_clearance   = 0.10;  // luz na stronę w otworze TPU pod szyjkę PETG [mm]

// --- Oczy i nosek (PLA / PETG) ---
eye_cap_d            = 6.5;   // średnica zewnętrzna kopułki oka [mm]
eye_cap_h            = 2.0;   // wysokość wystawania kopułki oka [mm]
eye_neck_d           = 4.0;   // średnica szyjki oka [mm]
eye_neck_h           = 1.7;   // długość szyjki oka (= ścianka TPU 1.6 mm + 0.1 mm) [mm]
eye_barb_d           = 5.4;   // średnica kołnierza kotwiącego („grzybka”) oka [mm]
eye_barb_h           = 1.8;   // wysokość kołnierza kotwiącego oka [mm]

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

### A. Korpus główny `cat_loaf_body` (TPU 95A)

1. **Bryła zewnętrzna tułowia (`union` + `hull`):**
   - **Dolny skos (`Z = 0.0–6.0 mm`):** `hull()` pomiędzy 2D zaokrąglonym prostokątem na `Z = 0.0 mm` (`38.0 × 44.0 mm`, promień naroży `R = 14.0 mm`, `linear_extrude(0.4)`) a zaokrąglonym prostokątem na `Z = 6.0 mm` (`48.0 × 54.0 mm`, promień naroży `R = 18.0 mm`, `linear_extrude(0.4)`). Przyrost `5.0 mm` na stronę przy `6.0 mm` wysokości daje bezpieczny kąt nawisu `39.8°`.
   - **Strefa środkowa (`Z = 6.0–18.0 mm`):** `linear_extrude(12.0)` z zaokrąglonego prostokąta `48.0 × 54.0 mm` (`R = 18.0 mm`).
   - **Górna kopuła (`Z = 18.0–36.0 mm`):** `hull()` pomiędzy górną płaszczyzną strefy środkowej (`Z = 18.0 mm`) a górną połową elipsoidy `scale([24.0, 27.0, 18.0]) sphere(r=1)` ze środkiem w `[0, 0, 18.0]`, spłaszczonej lekko na samym czubku (płaszczyzna cięcia na `Z = 36.0 mm`, dająca naturalną płaską strefę `~10 × 10 mm` pod uszko breloka).
2. **Uszy kotka (2×, symetryczne względem `X = 0`):**
   - Każde ucho jako `hull()` dwóch brył:
     - podstawa: `translate([±12.5, -6.0, 31.0]) scale([1.0, 0.75, 1.0]) sphere(r=6.5)`,
     - czubek: `translate([±15.0, -6.0, 42.0]) sphere(r=2.0)` (daje `Z_max = 44.0 mm`).
   - **Wgłębienie małżowiny (od frontu `-Y`):** odjąć `hull()` z `translate([±12.5, -10.2, 32.5]) scale([1.0, 0.6, 1.0]) sphere(r=3.5)` oraz `translate([±14.3, -8.5, 40.2]) sphere(r=1.2)` (głębokość wgłębienia ok. `1.8 mm`, zachowana minimalna grubość ucha `2.2 mm`).
3. **Ogonek (z tyłu `+Y`, płaskorzeźba bez podpór):**
   - Wypukły wałek `R = 3.0 mm` wtopiony w tylną ściankę (`Y = +25.5 mm`): sekwencja `hull()` sfer `R = 3.0 mm` po łuku litery „J”:
     - `[0.0, 25.5, 8.0]` → `[5.5, 25.0, 9.5]` → `[10.0, 23.0, 13.5]` → `[11.0, 22.0, 18.0]`.
   - Kąt wzniosu względem pionu `≤ 45°` (brak nawisów).
4. **Wąsiki (2×2 rowki na policzkach, `difference`):**
   - Po 2 poziome rowki na stronę na przednio-bocznych policzkach (`Y = -24.5..-26.5 mm`), realizowane walcami `Ø 1.2 mm` (głębokość wcięcia `0.8 mm`):
     - górny wąsik: od `[±11.5, -26.2, 17.5]` do `[±18.5, -22.5, 18.2]`,
     - dolny wąsik: od `[±11.5, -26.2, 14.8]` do `[±18.5, -22.5, 14.2]`.
5. **Wewnętrzna komora powietrzna (`difference`):**
   - Wycięcie wewnętrzne zachowujące ściankę `loaf_wall_t = 1.6 mm`:
     - Dolna strefa (`Z = 2.0–18.0 mm`): przekrój wewnętrzny `44.8 × 50.8 mm` (`R = 16.4 mm`) na `Z = 6.0–18.0 mm`, zwężony stożkowo w dół do `Z = 2.0 mm` (`36.0 × 42.0 mm`, `R = 12.5 mm`).
     - Górna strefa (`Z = 18.0–34.0 mm`): stożkowe sklepienie (`hull` do płaskiego sufitu `16.0 × 16.0 mm`, `R = 6.0 mm` na `Z = 34.0 mm`), co gwarantuje kąt wewnętrznego nawisu `≤ 42°` (czyste zamknięcie komory bez podpór) oraz grubość górnej ścianki pod kotwicą `loaf_crown_t = 2.0 mm` (`Z = 34.0–36.0 mm`).
6. **Gniazda montażowe (`difference`):**
   - **Gniazdo dolne pod płytkę sensoryczną (`[0, 0, 0]`):**
     - Walec przelotowy `Ø 24.0 mm` od `Z = -0.5` do `Z = 6.0 mm`.
     - Wewnętrzny rowek retencyjny: walec `Ø 26.8 mm` od `Z = 2.0` do `Z = 4.2 mm`, ze stożkowym przejściem `45°` u góry (`Z = 4.2–5.6 mm`, `Ø 26.8 mm` → `Ø 24.0 mm`) dla druku bez podpór.
   - **Gniazdo górne pod kotwicę breloka (`[0, -4.0, 34.0–36.0]`):**
     - Prostopadłościan przelotowy `6.2 mm (X) × 3.4 mm (Y)` od `Z = 33.5` do `Z = 36.5 mm`.
   - **Gniazda oczu (2×):**
     - Walce przelotowe wzdłuż osi `Y` (od `Y = -28.0` do `Y = -20.0 mm`) o średnicy `Ø 4.0 mm`, środki w `[±9.0, 0, 21.0]`.
   - **Gniazdo noska (1×):**
     - Walec przelotowy wzdłuż osi `Y` (od `Y = -28.0` do `Y = -20.0 mm`) o średnicy `Ø 3.2 mm`, środek w `[0.0, 0, 16.0]`.

### B. Dolna płytka sensoryczna `sensory_pad_insert` (PLA lub PETG)

- **Baza dysku:** walec `Ø 23.6 mm` (`24.0 - 2×0.2 mm`), wysokość `2.0 mm` (`Z = 0.0–2.0 mm`).
- **Kołnierz zatrzaskowy (wchodzący w rowek TPU):**
  - Walec `Ø 26.4 mm` (`26.8 - 2×0.2 mm`) na `Z = 2.0–3.2 mm` (`h = 1.2 mm`),
  - Górny stożek prowadzący `45°` ułatwiający wciśnięcie w TPU: od `Ø 26.4 mm` (`Z = 3.2 mm`) do `Ø 24.0 mm` (`Z = 4.4 mm`, `h = 1.2 mm`).
- **Motyw sensoryczny „Poduszeczka Łapki” (na stronie zewnętrznej `Z = 0.0 mm`):**
  - Zagłębienie miseczkowe w centrum dysku: walec `Ø 19.6 mm`, głębokość `0.8 mm` (`Z = 0.0–0.8 mm`) — pozostawia płaski pierścień oporowy szerokości `2.0 mm` na obwodzie, dzięki czemu kotek stoi idealnie prosto na biurku.
  - Wewnątrz miseczki wypukłe poduszeczki (wystają na `0.8 mm` z dna miseczki, czyli ich szczyty są zlicowane z `Z = 0.0 mm`, wyczuwalne kciukiem):
    - 1 duża poduszka centralna: elipsoida `8.5 × 7.0 mm` (wysokość `0.8 mm`), środek `[0.0, 2.0, 0.8]`.
    - 4 małe poduszki palców: spłaszczone półkule `Ø 3.6 mm` (wysokość `0.8 mm`) w łuku o promieniu `6.8 mm` (kąty `-54°, -18°, +18°, +54°` względem osi `-Y`, środki w `[±5.5, -2.0]` i `[±2.1, -4.5]`).
- **Otwór odpowietrzający:** centralny walec przelotowy `Ø 2.5 mm` w `[0.0, 2.0, 0]` (przez środek dużej poduszeczki łapki — estetycznie ukryty w wzorze).

### C. Kotwica breloka `keyring_anchor` (PETG)

- **Kształt (profil 2D wyciągnięty przez `linear_extrude`):**
  - Górne uszko: `hull()` prostokąta podstawy `9.5 × 2.75 mm` i półokręgu `R = 4.75 mm` na szczycie; wycięcie `difference()` cylindrem `Ø 4.5 mm` ze środkiem `3.75 mm` powyżej szyjki (wyciągnięcie `3.2 mm`, krawędzie otworu sfazowane `0.4 mm × 45°`).
  - Szyjka: prostopadłościan `6.0 × 2.2 × 3.2 mm` łączący uszko z poprzeczką.
  - Poprzeczka kotwiąca (T-bar): prostopadłościan `12.0 × 3.0 × 4.6 mm` wyśrodkowany względem szyjki (wystaje po `3.0 mm` na stronę w osi szerokości i po `0.7 mm` w osi grubości), z fazami `0.8 mm × 45°` na wszystkich krawędziach styku z TPU.

### D. Oczy `cat_eye` (PLA/PETG, 2 szt.)

- **Kształt (`rotate_extrude` lub złożenie brył obrotowych):**
  - `Z = 0.0–1.8 mm`: ścięty stożek prowadzący (grzybek): dolna średnica `Ø 3.2 mm` → górna średnica `Ø 5.4 mm` na wysokości `1.1 mm` (kąt `45°`) + walec `Ø 5.4 mm` o wysokości `0.7 mm`.
  - `Z = 1.8–3.5 mm`: walec szyjki `Ø 4.0 mm` (wysokość `1.7 mm`).
  - `Z = 3.5–5.5 mm`: spłaszczona półkula (`scale([1, 1, 2.0/3.25]) sphere(r=3.25)` obcięta od dołu na `Z = 3.5 mm`).

### E. Nosek `cat_nose` (PLA/PETG, 1 szt.)

- **Kształt:**
  - `Z = 0.0–1.6 mm`: stożek `Ø 2.6 mm` → `Ø 4.4 mm` (`h = 0.9 mm`, kąt `45°`) + walec `Ø 4.4 mm` (`h = 0.7 mm`).
  - `Z = 1.6–3.3 mm`: walec szyjki `Ø 3.2 mm` (`h = 1.7 mm`).
  - `Z = 3.3–4.8 mm`: zaokrąglony trójkąt (2D `offset(r=1.0)` z trójkąta o szerokości bazowej `3.5 mm` i wysokości `2.2 mm`, dający `5.5 × 4.2 mm`) wyciągnięty przez `linear_extrude(height=1.5)` z górnym ścięciem/zaokrągleniem krawędzi `R = 0.6 mm` (`minkowski` lub faza `0.5 mm × 45°`).

---

## 5. Połączenia, tolerancje i kolejność montażu

| Połączenie | Typ pasowania | Wymiar gniazda (TPU) | Wymiar elementu | Luz na stronę | Uwagi |
| :--- | :--- | :--- | :--- | :---: | :--- |
| `keyring_anchor` ↔ Korpus TPU | Wkładane od wewnątrz | `6.2 × 3.4 mm` | `6.0 × 3.2 mm` | `0.10 mm` | Poprzeczka `12.0 × 4.6 mm` blokuje wyrwanie |
| `cat_eye` ↔ Korpus TPU | Wcisk z kołnierzem | `Ø 4.0 mm` | szyjka `Ø 4.0 mm`, grzybek `Ø 5.4 mm` | `0.00 mm` | TPU rozciąga się i zamyka za grzybkiem |
| `cat_nose` ↔ Korpus TPU | Wcisk z kołnierzem | `Ø 3.2 mm` | szyjka `Ø 3.2 mm`, grzybek `Ø 4.4 mm` | `0.00 mm` | Jak wyżej |
| `sensory_pad_insert` ↔ Korpus TPU | Zatrzask w rowku | otwór `Ø 24.0`, rowek `Ø 26.8` | baza `Ø 23.6`, kołnierz `Ø 26.4` | `0.20 mm` | Pewne trzymanie + możliwość wyjęcia |

### Kolejność montażu (bez użycia kleju)
1. **Kotwica breloka (`C1`):** włożyć od wewnątrz przez dolny otwór `Ø 24.0 mm` i przecisnąć uszko przez górną szczelinę w głowie kotka.
2. **Oczy (`C2`) i nosek (`C3`):** wcisnąć od zewnątrz stożkowym grzybkiem w gniazda na pyszczku (w razie potrzeby docisnąć palcem od wewnątrz przez otwór `Ø 24.0 mm`).
3. **Płytka sensoryczna (`M1-2`):** wcisnąć w dolny otwór `Ø 24.0 mm`, aż kołnierz zaskoczy w rowku retencyjnym TPU.
4. **Kółko do kluczy:** przełożyć standardowe metalowe kółko przez otwór `Ø 4.5 mm` w kotwicy PETG.

---

## 6. Zalecenia drukowe (QIDI Max4 / dysza 0.4 mm)

- **Korpus TPU 95A (`cat_loaf_body`):**
  - **Ścianki (obrysy):** `3` obrysy przy szerokości ścieżki `0.40 mm` (= miękkie, sprężyste ścianki `1.2 mm` na bokach i lokalne `1.6 mm` z przodu przy oczkach).
  - **Wypełnienie:** `0%` (komora powietrzna zaprojektowana w geometrii — najprzyjemniejsze, miękkie ugięcie); opcjonalnie `5–8% Gyroid`, jeśli użytkownik preferuje twardszy, szybszy powrót.
  - **Podpory:** wyłączone (wszystkie kąty `≤ 45°`).
  - **Prędkość i retrakcja:** wolny druk `30–40 mm/s`, minimalna retrakcja (`0.4–0.8 mm` dla direct drive), włączone „avoid crossing perimeters” aby uniknąć nitek wewnątrz gniazd.
- **Kotwica breloka (`keyring_anchor`, PETG):**
  - **Ścianki:** `4` obrysy, wypełnienie `100%`, warstwa `0.16 mm`, chłodzenie `30–50%`.
- **Oczy, nosek i płytka sensoryczna (PLA lub PETG):**
  - **Wysokość warstwy:** `0.12–0.16 mm` (gładkie zaokrąglenia kopułek oczu i poduszeczek łapki), `3` obrysy, `15–20%` wypełnienia.
- **Bezpieczeństwo i ergonomia:** wszystkie krawędzie zewnętrzne mają promień zaokrąglenia `≥ 0.6 mm` lub fazy `45°`, brak ostrych narożników mogących haczyć o kieszeń lub drażnić dłoń podczas długiego ugniatania.

---

## 7. Konfiguracja QIDI Studio (QIDI Max4 + QIDI Box + Polar Cooler)

Poniższa konfiguracja została przygotowana pod **QIDI Max4 (X-Max 4)** z dyszą **0.4 mm**, **QIDI Box** oraz **Polar Cooler** dla Twoich 3 filamentów:
- **GEEETECH TPU 1.75 mm (95A)** — miękki korpus „mochi” (`cat_loaf_body`),
- **JAYO Rapid Matte PETG High Speed 1.75 mm** — wytrzymała kotwica breloka (`keyring_anchor`),
- **GIANTARM PLA 1.75 mm** — dolna płytka sensoryczna łapki (`sensory_pad_insert`), oczy (`cat_eye` ×2) i nosek (`cat_nose`).

### Wygenerowane pliki konfiguracyjne (`profiles/`)

| Plik | Typ w QIDI Studio | Zastosowanie |
| :--- | :--- | :--- |
| `profiles/GEEETECH_TPU_95A_XMax4_04.json` | Filament | Korpus główny z TPU 95A (`225 °C`, stół `45 °C`, maks. `3.2 mm³/s`, `Z-hop = 0`, retrakcja `0.6 mm`) |
| `profiles/JAYO_Rapid_Matte_PETG_XMax4_04.json` | Filament | Kotwica breloka z PETG (`235 °C`, stół `75 °C`, nawiew `40–70%`) |
| `profiles/GIANTARM_PLA_XMax4_04.json` | Filament | Płytka łapki, oczy i nosek z PLA (`210 °C`, stół `55 °C`, nawiew `80–100%`) |
| `profiles/0.20mm_Squishy_Cat_TPU_XMax4_04.json` | Proces | Korpus TPU: warstwa `0.20 mm`, `3` obrysy (`1.2 mm`), wypełnienie `0%`, `35–40 mm/s`, szew `back`, bez podpór |
| `profiles/0.16mm_Keyring_Anchor_PETG_XMax4_04.json` | Proces | Kotwica breloka: warstwa `0.16 mm`, `4` obrysy, **`100%` wypełnienia** (maks. wytrzymałość uszka), bez podpór |
| `profiles/0.12mm_Paw_Pad_And_Face_PLA_XMax4_04.json` | Proces | Płytka łapki, oczy i nosek: warstwa `0.12 mm` (gładkie kopułki poduszeczek i oczu), `3` obrysy, **brim `4 mm`**, bez podpór |

### Import do QIDI Studio
1. Otwórz **QIDI Studio** i wybierz drukarkę **`X-Max 4 0.4 nozzle`**.
2. Przejdź do **`File → Import → Import Configs...`** i zaznacz wszystkie 6 plików `.json` z katalogu `profiles/`.
3. Wyeksportuj osobne pliki STL z [squishy-cat.scad](file:///home/kk/Desktop/3d-printing-models/toys/squishi-cat/squishy-cat.scad) (zmieniając `render_mode`) i drukuj w **3 osobnych stołach (3 plate'ach)** wg materiału:
   - **Plate 1 (TPU 95A — szpula zewnętrzna):** `body` → proces `0.20mm Squishy Cat TPU 95A` + filament `GEEETECH TPU 95A`.
   - **Plate 2 (PETG — QIDI Box):** `keyring_anchor` → proces `0.16mm Keyring Anchor PETG 100%` + filament `JAYO Rapid Matte PETG`.
   - **Plate 3 (PLA — QIDI Box):** `sensory_pad` + `eye` (2×) + `nose` → proces `0.12mm Paw Pad & Face PLA` + filament `GIANTARM PLA` *(dla `sensory_pad` możesz opcjonalnie wyłączyć brim na poziomie obiektu, bo ma dużą płaską podstawę `Ø 23.6 mm`)*.

> **KRYTYCZNA UWAGA (QIDI Box vs TPU 95A):**
> **NIE ładuj GEEETECH TPU 95A do QIDI Box!** Elastyczny TPU zagina się i blokuje w rurkach PTFE oraz podajniku QIDI Box. Korpus z TPU drukuj **wyłącznie ze szpuli zewnętrznej (External Spool)** z luźnym podaniem prosto do ekstrudera. **QIDI Box** wykorzystaj dla **JAYO Rapid Matte PETG** i **GIANTARM PLA**.

### Checklista przed wydrukiem
- [ ] **Dysza:** zamontowana i czysta dysza **`0.4 mm`**.
- [ ] **Suszenie filamentów:**
  - **GEEETECH TPU 95A:** `50 °C` przez `4–6 h` (zapobiega bąbelkowaniu i gwarantuje szczelność komory dla efektu „slow-rise” z otworem `Ø 1.6 mm`).
  - **JAYO Rapid Matte PETG:** `55–60 °C` przez `6–8 h`.
  - **GIANTARM PLA:** opcjonalnie `45 °C` przez `4 h`, jeśli szpula była długo otwarta.
- [ ] **Płyta robocza:** teksturowana płyta PEI umyta ciepłą wodą z płynem i odtłuszczona IPA.
  - **Pod TPU 95A:** cienka warstwa **kleju w sztyfcie (PVA)** jako warstwa rozdzielająca (chroni `1.2 mm` ścianki przed rozerwaniem przy odrywaniu od PEI).
  - **Pod PETG i PLA:** czysta płyta PEI.

### Jak drukować na QIDI Max4 (komora i Polar Cooler)
- **Górna pokrywa / drzwiczki:** **uchylone lub zdjęte** (zapobiega *heat creep* przy TPU i PLA).
- **Polar Cooler:** **WŁĄCZONY** (chłodzi komorę i poprawia gładkość kopułek poduszeczek łapki oraz sklepienia komory `≤ 40°`).
- **Grzanie komory (`chamber_temperatures`):** **WYŁĄCZONE (`0 °C`)**.

### Po zakończeniu wydruku
- **Chłodzenie stołu:** poczekaj, aż płyta PEI ostygnie poniżej `30 °C` przed zdjęciem korpusu TPU i wkładek.
- **Usunięcie brima:** delikatnie odłam/odetnij `4 mm` brim z czubków grzybków oczu i noska, aby lekko weszły w gniazda pyszczka.
- **Kontrola otworu odpowietrzającego (`Ø 1.6 mm`):** sprawdź, czy centralny otworek w płytce łapki jest w pełni drożny (w razie potrzeby przetkaj igłą do dyszy lub wiertłem `1.5 mm`).
