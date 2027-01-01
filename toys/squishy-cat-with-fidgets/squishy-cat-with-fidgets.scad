// =============================================================================
// Compact Hybrid Squishy + Fidget Cat ("Kotek Hybrydowy") - Keychain & Fidget
// =============================================================================
// Specyfikacja: ./README.md
// Drukarka:     QIDI Max4 (dysza 0.4 mm)
// Materiały:    Korpus - TPU 95A
//               Kotwica breloka + Moduły Fidget (A i B) - PETG
//               Oczy / Nosek / Nakładka klikera - PLA lub PETG
// Układ:        [0, 0, 0] = środek podstawy korpusu na stole roboczym (Z = 0)
//               X = szerokość, Y = głębokość (-Y przód/fidget, +Y plecki), Z = wysokość
// =============================================================================

/* [Tryb podglądu i eksportu] */
// "assembly_spinner" - złożony kotek z Modułem A (obrotowy dysk print-in-place)
// "assembly_clicker" - złożony kotek z Modułem B (sprężysty kliker)
// "cross_section"    - przekrój wzdłużny (X = 0) z zamontowanym klikerem
// "print_plate"      - wszystkie elementy ułożone na stole w orientacji druku
// Pojedyncze części do eksportu STL/3MF:
// "body", "fidget_spinner", "fidget_clicker_body", "fidget_clicker_cap",
// "keyring_anchor", "eye", "nose"
render_mode = "assembly_spinner"; // [assembly_spinner, assembly_clicker, cross_section, print_plate, body, fidget_spinner, fidget_clicker_body, fidget_clicker_cap, keyring_anchor, eye, nose]

/* [Parametry drukarki i DFM (QIDI Max4)] */
nozzle_diameter        = 0.40;  // średnica dyszy [mm] (zalecana 0.4 mm)
shrinkage_compensation = 1.00;  // współczynnik kompensacji skurczu (1.00 dla TPU/PLA/PETG)
eps                    = 0.01;  // margines przenikania Boolean (bezpieczeństwo manifold)

// Dynamiczna kontrola rozdzielczości siatki (bez sztywnego globalnego $fn)
$fa = 6;
$fs = max(0.30, nozzle_diameter * 0.75);

/* [Parametry korpusu hybrydowego - TPU 95A] */
hyb_w                = 50.0;  // maksymalna szerokość tułowia (X) [mm]
hyb_d                = 42.0;  // maksymalna głębokość tułowia (Y) [mm]
hyb_head_z_top       = 46.0;  // wysokość korony głowy bez uszu (Z) [mm]
hyb_total_h          = 52.5;  // wysokość całkowita z pełniejszymi uszami (Z) [mm]
hyb_wall_t           = 3 * nozzle_diameter; // 1.2 mm = 3 obrysy (miękkie boki, plecki i głowa)
hyb_face_wall_t      = 4 * nozzle_diameter; // 1.6 mm = lokalne wzmocnienie przodu twarzy pod oczka/nosek
hyb_crown_t          = 2.0;   // wzmocniona ścianka pod kotwicą breloka [mm]
belly_flat_y         = -20.5; // przednia płaszczyzna brzuszka pod moduł fidget [mm]
ear_tip_r            = 2.5;   // zaokrąglone, wygodne w dłoni czubki uszu [mm]
vent_hole_d          = 1.8;   // dolny otwór odpowietrzający komorę [mm]

/* [Gniazdo brzuszne i moduły fidget - PETG / PLA] */
belly_slot_z         = 15.5;  // wysokość osi gniazda fidgetowego [mm]
belly_slot_d         = 24.0;  // średnica otworu przedniego w TPU [mm]
belly_groove_d       = 26.8;  // średnica wewnętrznego rowka retencyjnego [mm]
belly_bezel_d        = 30.8;  // zewnętrzna średnica kołnierza TPU wokół gniazda (pełna ścianka 360°) [mm]
belly_bezel_fillet   = 1.2;   // miękkie ścięcie/zaokrąglenie przedniej krawędzi kołnierza [mm]
belly_groove_depth1  = 2.0;   // początek rowka od czoła gniazda [mm]
belly_groove_depth2  = 4.5;   // koniec rowka od czoła gniazda [mm]
fidget_clearance_tpu = 0.20;  // luz promieniowy modułu fidget w gnieździe TPU [mm]
fidget_module_thick  = 8.5;   // całkowita grubość modułu fidgetowego [mm]

// Moduł A: Obrotowy dysk print-in-place
pip_clearance        = 0.30;  // luz print-in-place (XY i Z) dla dyszy 0.4 mm [mm]

// Moduł B: Sprężysty kliker (sprężyna drukowana płasko na Z=0 bez podpór!)
spring_thick         = 1.0;   // grubość ramion sprężyny PETG [mm]
spring_width         = 1.8;   // wysokość (w osi Z) ramion sprężyny [mm]
clicker_travel       = 2.0;   // skok roboczy przycisku [mm]
clicker_cap_clearance = 0.10; // ciasny wcisk trzpienia nakładki w piastę [mm]

/* [Kotwica breloka - PETG (unifikacja z Modelem 1)] */
keyring_pos_y        = 0.0;   // centralnie w koronie głowy [mm]
keyring_hole_d       = 4.5;   // otwór na standardowe kółko metalowe [mm]
keyring_ring_wall    = 2.0;   // ścianka wokół otworu (PETG 100% wypełnienia) [mm]
keyring_ear_w        = keyring_hole_d + 2 * keyring_ring_wall; // 8.5 mm
keyring_ear_center_z = 2.25;  // zlicowanie szczytu uszka z linią uszu kotka [mm]
keyring_thick        = 3.2;   // grubość szyjki i uszka [mm]
keyring_neck_w       = 6.0;   // szerokość szyjki [mm]
keyring_neck_h       = hyb_crown_t + 0.2; // 2.2 mm
keyring_bar_w        = 12.0;  // szerokość wewnętrznej poprzeczki kotwiącej [mm]
keyring_bar_h        = 3.0;   // wysokość poprzeczki kotwiącej [mm]
keyring_bar_thick    = 4.6;   // grubość poprzeczki kotwiącej [mm]
tpu_slot_clearance   = 0.10;  // luz na stronę w otworze TPU [mm]

/* [Oczy i nosek - PLA / PETG (unifikacja z Modelem 1)] */
eye_pos_x            = 8.5;   // rozstaw oczu od osi symetrii [mm]
eye_pos_z            = 38.0;  // wysokość oczu na głowie [mm]
eye_cap_d            = 6.5;
eye_cap_h            = 2.0;
eye_neck_d           = 4.0;
eye_neck_h           = 1.7;
eye_barb_d           = 5.4;
eye_barb_h           = 1.8;
eye_tip_d            = 3.2;

nose_pos_z           = 33.8;  // wysokość noska [mm]
nose_w               = 5.5;
nose_h               = 4.2;
nose_cap_h           = 1.5;
nose_fillet_r        = 1.0;
nose_neck_d          = 3.2;
nose_neck_h          = 1.7;
nose_barb_d          = 4.4;
nose_barb_h          = 1.6;
nose_tip_d           = 2.6;

// =============================================================================
// POMOCNICZE MODUŁY GEOMETRYCZNE
// =============================================================================

module rounded_rect_2d(w, d, r) {
    r_clamped = min(r, min(w, d) / 2 - eps);
    offset(r = r_clamped)
        square([w - 2 * r_clamped, d - 2 * r_clamped], center = true);
}

module rounded_rect_slice(w, d, r, z, h = 0.2) {
    translate([0, 0, z])
        linear_extrude(height = h)
            rounded_rect_2d(w, d, r);
}

// Poziomy otwór z profilem kropli wody (teardrop 45°) dla druku bez podpór
// Oś otworu wzdłuż +Y (od y = 0 do y = len)
module teardrop_hole_y(d, len, top_cap_h = 2.5) {
    r = d / 2;
    rotate([-90, 0, 0])
        linear_extrude(height = len)
            intersection() {
                union() {
                    circle(r = r);
                    polygon([
                        [-r * cos(45), -r * sin(45)],
                        [ r * cos(45), -r * sin(45)],
                        [0, -r / sin(45)]
                    ]);
                }
                // Przycięcie czubka łezki, aby nie rozciągała otworu zbyt wysoko
                translate([-r - 1, -(r + top_cap_h)])
                    square([2 * r + 2, 2 * r + top_cap_h + 1]);
            }
}

module cat_nose_2d(w, h, r) {
    bw = max(0.2, w - 2 * r);
    bh = max(0.2, h - 2 * r);
    offset(r = r)
        polygon([
            [-bw / 2,  bh * 0.45],
            [ bw / 2,  bh * 0.45],
            [ 0,      -bh * 0.55]
        ]);
}

// Wspólny profil zewnętrzny obudowy modułu fidget (Z=0 tył/wnętrze -> Z=h przód/kciuk)
// Kołnierz zatrzaskowy na Z = 4.3..6.5 mm trafia dokładnie w rowek TPU (2.0..4.5 mm od czoła)
module fidget_housing_outer(h = fidget_module_thick) {
    outer_d    = belly_slot_d - 2 * fidget_clearance_tpu;   // 23.6 mm
    flange_d   = belly_groove_d - 2 * fidget_clearance_tpu; // 26.4 mm
    flange_z2  = fidget_module_thick - belly_groove_depth1; // 6.5 mm
    flange_z1  = flange_z2 - 2.2;                           // 4.3 mm
    lead_h     = (flange_d - outer_d) / 2;                  // 1.4 mm (kąt 45° - bez podpór!)

    union() {
        // Tylna strefa bazowa (Z = 0 .. flange_z1 - lead_h)
        cylinder(d = outer_d, h = flange_z1 - lead_h + eps);
        // Stożek prowadzący 45° (ułatwia wciśnięcie w TPU i drukuje się bez podpór)
        translate([0, 0, flange_z1 - lead_h])
            cylinder(d1 = outer_d, d2 = flange_d, h = lead_h + eps);
        // Walec kołnierza zatrzaskowego
        translate([0, 0, flange_z1])
            cylinder(d = flange_d, h = flange_z2 - flange_z1 + eps);
        // Przedni kołnierz bazowy do wysokości h
        if (h > flange_z2) {
            translate([0, 0, flange_z2])
                cylinder(d = outer_d, h = h - flange_z2);
        }
    }
}

// =============================================================================
// CZĘŚĆ M2-1: KORPUS HYBRYDOWY (TPU 95A)
// =============================================================================

module cat_hybrid_outer_shell() {
    union() {
        // 1. Tułów (Z = 0..32 mm) ze spłaszczeniem strefy brzusznej (-Y)
        intersection() {
            union() {
                // Dolny skos (Z = 0..8 mm, kąt nawisu ~41.2° <= 45°)
                hull() {
                    rounded_rect_slice(36.0, 30.0, 12.0, 0, 0.2);
                    rounded_rect_slice(hyb_w, hyb_d, 17.0, 7.8, 0.2);
                }
                // Strefa główna tułowia (Z = 8..22 mm)
                translate([0, 0, 8.0 - eps])
                    linear_extrude(height = 14.0 + 2 * eps)
                        rounded_rect_2d(hyb_w, hyb_d, 17.0);
                // Przewężenie szyi (Z = 22..31 mm)
                hull() {
                    rounded_rect_slice(hyb_w, hyb_d, 17.0, 21.8, 0.2);
                    rounded_rect_slice(40.0, 34.0, 14.0, 30.8, 0.2);
                }
                // Obły, zintegrowany kołnierz gniazda brzusznego (pełne 360° wokół modułu fidget,
                // z miękką fazą 1.2 mm z przodu; dół kołnierza na Z=0.1 mm styka się ze stołem)
                translate([0, belly_flat_y, belly_slot_z])
                    rotate([-90, 0, 0]) {
                        cylinder(
                            d1 = belly_bezel_d - 2 * belly_bezel_fillet,
                            d2 = belly_bezel_d,
                            h  = belly_bezel_fillet + eps
                        );
                        translate([0, 0, belly_bezel_fillet])
                            cylinder(d = belly_bezel_d, h = 8.5);
                    }

                // Dwie obłe przednie łapki siedzącego kotka na Z = 0 (naturalnie podpierają kołnierz)
                for (sx = [-1, 1]) {
                    translate([sx * 12.2, -18.2, 3.2])
                        scale([4.8 / 4.0, 4.5 / 4.0, 3.8 / 4.0])
                            sphere(r = 4.0);
                }
            }
            // Płaskie lądowisko brzuszka w Y = belly_flat_y (-20.5 mm) i płaska podstawa Z >= 0
            translate([-hyb_w, belly_flat_y, 0])
                cube([2 * hyb_w, 2 * hyb_d, 35.0]);
        }

        // 2. Głowa (Z = 28..46 mm) z płaskim lądowiskiem korony na Z = 46.0 mm
        intersection() {
            hull() {
                rounded_rect_slice(40.0, 34.0, 14.0, 29.8, 0.2);
                translate([0, 0, 36.5])
                    scale([1.0, 38.0 / 46.0, 10.5 / 23.0])
                        sphere(r = 23.0); // rzeczywisty promień dla gładkiej siatki $fs
            }
            translate([-hyb_w, -hyb_d, 28.0])
                cube([2 * hyb_w, 2 * hyb_d, hyb_head_z_top - 28.0]);
        }

        // 3. Pełniejsze uszy (2x, Z = 41..52.5 mm)
        for (sx = [-1, 1]) {
            hull() {
                translate([sx * 11.8, -1.5, 41.5])
                    scale([1.0, 0.78, 1.0])
                        sphere(r = 5.8);
                translate([sx * 14.0, -1.5, hyb_total_h - ear_tip_r])
                    sphere(r = ear_tip_r);
            }
        }

        // 4. Mały ogonek na pleckach (+Y, płaskorzeźba bez podpór)
        tail_pts = [
            [ 0.0, 19.8,  7.0],
            [ 5.0, 19.4,  8.8],
            [ 9.0, 18.0, 12.5],
            [10.0, 17.2, 16.5]
        ];
        for (i = [0 : len(tail_pts) - 2]) {
            hull() {
                translate(tail_pts[i])     sphere(r = 2.6);
                translate(tail_pts[i + 1]) sphere(r = 2.6);
            }
        }
    }
}

module cat_hybrid_inner_cavity() {
    ceil_z     = hyb_head_z_top - hyb_crown_t; // 44.0 mm
    wt         = hyb_wall_t;                   // 1.2 mm (miękkie boki, plecki i głowa)
    face_extra = hyb_face_wall_t - hyb_wall_t; // +0.4 mm lokalnego wzmocnienia przodu twarzy

    intersection() {
        union() {
            // Dolna strefa komory (Z = 2.0..8.0 mm)
            hull() {
                rounded_rect_slice(36.0 - 2 * wt, 30.0 - 2 * wt, 10.8, 2.0, 0.2);
                rounded_rect_slice(hyb_w - 2 * wt, hyb_d - 2 * wt, 15.8, 7.8, 0.2);
            }
            // Środkowa komora tułowia (Z = 8.0..22.0 mm)
            translate([0, 0, 8.0 - eps])
                linear_extrude(height = 14.0 + 2 * eps)
                    rounded_rect_2d(hyb_w - 2 * wt, hyb_d - 2 * wt, 15.8);
            // Szyja i głowa -> stożkowe sklepienie <= 42° do płaskiego sufitu (18 x 16 mm)
            hull() {
                rounded_rect_slice(hyb_w - 2 * wt, hyb_d - 2 * wt, 15.8, 21.8, 0.2);
                rounded_rect_slice(40.0 - 2 * wt, 34.0 - 2 * wt, 12.8, 31.8, 0.2);
            }
            hull() {
                rounded_rect_slice(40.0 - 2 * wt, 34.0 - 2 * wt, 12.8, 31.8, 0.2);
                rounded_rect_slice(18.0, 16.0, 6.0, ceil_z - 0.2, 0.2);
            }
        }
        // Lokalne wzmocnienie przodu twarzy (1.6 mm) przy oczkach i nosku (Z > 30 mm)
        union() {
            translate([-hyb_w, -hyb_d, 0])
                cube([2 * hyb_w, 2 * hyb_d, 30.0]);
            translate([-hyb_w, -(19.0 - hyb_face_wall_t) + face_extra * 0.2, 30.0 - eps])
                cube([2 * hyb_w, 2 * hyb_d, hyb_head_z_top]);
        }
    }
}

module cat_hybrid_body() {
    difference() {
        cat_hybrid_outer_shell();

        // 1. Wewnętrzna komora powietrzna (z zachowaniem pełnej tulei 360° wokół gniazda fidget!)
        difference() {
            cat_hybrid_inner_cavity();
            // Tuleja wzmacniająca gniazdo brzuszne (głębokość 6.5 mm od czoła)
            translate([0, belly_flat_y, belly_slot_z])
                rotate([-90, 0, 0])
                    cylinder(d = belly_bezel_d, h = 6.5);
        }

        // 2. Wgłębienia małżowin uszu (od frontu -Y)
        for (sx = [-1, 1]) {
            hull() {
                translate([sx * 12.0, -5.0, 43.8])
                    scale([1.0, 0.55, 1.0])
                        sphere(r = 2.4);
                translate([sx * 13.6, -3.8, hyb_total_h - 3.2])
                    sphere(r = 0.9);
            }
        }

        // 3. Boczne żebra ugniatające (po 3 poziome rowki na stronę: X = ±25 mm)
        // Głębokość wcięcia 0.4 mm przy ściance 1.2 mm zachowuje min. 0.8 mm (2 pełne obrysy)
        for (sx = [-1, 1]) {
            for (rz = [11.5, 16.0, 20.5]) {
                translate([sx * (hyb_w / 2 + 0.9), 0, rz])
                    rotate([90, 0, 0])
                        cylinder(r = 1.3, h = 20.0, center = true);
            }
        }

        // 3b. Pionowe rowki paluszków na przednich łapkach (2x2)
        for (sx = [-1, 1]) {
            for (dx = [-1.4, 1.4]) {
                hull() {
                    translate([sx * 12.2 + dx, -20.5, 1.6]) sphere(r = 0.45);
                    translate([sx * 12.2 + dx, -20.3, 4.2]) sphere(r = 0.45);
                }
            }
        }

        // 4. Wąsiki (2x2 rowki na policzkach głowy)
        for (sx = [-1, 1]) {
            hull() {
                translate([sx * 11.5, -16.8, 35.2]) sphere(r = 0.55);
                translate([sx * 17.5, -13.0, 35.8]) sphere(r = 0.55);
            }
            hull() {
                translate([sx * 11.5, -16.8, 32.8]) sphere(r = 0.55);
                translate([sx * 17.5, -13.0, 32.3]) sphere(r = 0.55);
            }
        }

        // 5. Gniazdo brzuszne Ø 24.0 mm na wymienny moduł fidget (subtelny profil teardrop)
        // Otwór główny przelotowy do komory (umożliwia montaż kotwicy breloka od środka!)
        translate([0, belly_flat_y - 1.5, belly_slot_z])
            teardrop_hole_y(d = belly_slot_d, len = 14.0, top_cap_h = 0.8);
        // Wewnętrzny rowek retencyjny Ø 26.8 mm (głębokość 2.0..4.5 mm od czoła)
        translate([0, belly_flat_y + belly_groove_depth1, belly_slot_z])
            teardrop_hole_y(d = belly_groove_d, len = belly_groove_depth2 - belly_groove_depth1, top_cap_h = 0.8);

        // 6. Gniazdo górne pod kotwicę breloka (przelotowe do komory)
        translate([0, keyring_pos_y, hyb_head_z_top - hyb_crown_t - 1.0])
            linear_extrude(height = hyb_crown_t + 2.0)
                square([
                    keyring_neck_w + 2 * tpu_slot_clearance,
                    keyring_thick  + 2 * tpu_slot_clearance
                ], center = true);

        // 7. Gniazda oczu (2x) i noska (1x) na głowie
        for (sx = [-1, 1]) {
            translate([sx * eye_pos_x, -21.0, eye_pos_z])
                teardrop_hole_y(d = eye_neck_d, len = 10.0, top_cap_h = 0.8);
        }
        translate([0, -21.0, nose_pos_z])
            teardrop_hole_y(d = nose_neck_d, len = 10.0, top_cap_h = 0.7);

        // 8. Dolny otwór odpowietrzający komorę powietrzną
        translate([0, 4.0, -eps])
            cylinder(d = vent_hole_d, h = 5.0);
    }
}

// =============================================================================
// CZĘŚĆ M2-2A: MODUŁ FIDGET A — OBROTOWY DYSK PRINT-IN-PLACE (PETG)
// Orientacja druku: na płasko (Z = 0 to strona wewnętrzna, Z = 8.5 strona kciuka)
// =============================================================================

module fidget_spinner_dial() {
    h      = fidget_module_thick; // 8.5 mm
    r_st   = 18.6 / 2;            // 9.3 mm (wewnętrzny promień statora)
    r_v    = r_st - 1.375;        // 7.925 mm (wierzchołek V-groove 45° na Z = 4.25 mm)
    r_rot  = r_st - pip_clearance; // 9.0 mm (zewnętrzny promień rotora, luz 0.30 mm)
    r_rot_v = r_v - pip_clearance; // 7.625 mm (dokładny offset 0.30 mm po skosie)

    // 1. Stator (zewnętrzny pierścień z kołnierzem zatrzaskowym i profilem V-groove)
    difference() {
        fidget_housing_outer(h = h);

        // Wycięcie wewnętrznego otworu z profilem V-groove (45° - bez podpór!)
        rotate_extrude(angle = 360)
            polygon([
                [0,    -eps],
                [r_st, -eps],
                [r_st, 1.5],
                [r_v,  h / 2],
                [r_st, h - 1.5],
                [r_st, h + eps],
                [0,    h + eps]
            ]);
    }

    // 2. Rotor (wewnętrzny dysk pod kciuk z pasującym profilem V-groove i luzem 0.30 mm)
    difference() {
        union() {
            rotate_extrude(angle = 360)
                polygon([
                    [0,       0],
                    [r_rot,   0],
                    [r_rot,   1.5],
                    [r_rot_v, h / 2],
                    [r_rot,   h - 1.5],
                    [r_rot,   h],
                    [0,       h]
                ]);

            // 12 promieniowych karbów chwytnych pod kciuk
            for (i = [0 : 11]) {
                rotate([0, 0, i * 30])
                    translate([6.4, 0, h - 0.1])
                        hull() {
                            translate([-1.0, 0, 0]) cylinder(r = 0.45, h = 0.65);
                            translate([ 1.0, 0, 0]) cylinder(r = 0.45, h = 0.65);
                        }
            }
        }

        // Ergonomiczne wklęsłe zagłębienie pod kciuk w centrum rotora
        translate([0, 0, h + 17.0])
            sphere(r = 18.0);
    }
}

// =============================================================================
// CZĘŚĆ M2-2B: MODUŁ FIDGET B — SPRĘŻYSTY KLIKER (PETG + PLA)
// DFM QIDI Max4: 3-ramienna sprężyna spiralna leży płasko na Z = 0 (ZERO PODPÓR!)
// Po wciśnięciu piasta ugina się o 2.0 mm w głąb pustej komory powietrznej kotka.
// =============================================================================

module spiral_spring_arm_2d(r_in, r_out, thick, arc_deg = 135, steps = 20) {
    // Jedno ramię spiralne od piasty (r_in) do pierścienia zewnętrznego (r_out)
    pts_outer = [
        for (i = [0 : steps])
            let(
                t = i / steps,
                a = arc_deg * t,
                r = r_in + (r_out - r_in) * t + thick / 2
            )
            [r * cos(a), r * sin(a)]
    ];
    pts_inner = [
        for (i = [steps : -1 : 0])
            let(
                t = i / steps,
                a = arc_deg * t,
                r = r_in + (r_out - r_in) * t - thick / 2
            )
            [r * cos(a), r * sin(a)]
    ];
    polygon(concat(pts_outer, pts_inner));
}

module fidget_clicker_body() {
    ring_h     = 7.5;  // wysokość obudowy (nakładka dodaje +1.0 mm -> 8.5 mm)
    inner_d    = 19.2; // średnica wewnętrzna pierścienia
    hub_d      = 6.4;  // średnica centralnej piasty
    hub_h      = 6.2;  // wysokość piasty
    pin_hole_d = 3.6;  // otwór pod trzpień nakładki

    union() {
        // 1. Zewnętrzny pierścień z kołnierzem zatrzaskowym i wewnętrznym stopniem oporowym
        difference() {
            fidget_housing_outer(h = ring_h);

            // Przelotowe wnętrze pod sprężynę i ruch nakładki
            translate([0, 0, -eps])
                cylinder(d = inner_d, h = ring_h + 2 * eps);
        }

        // 2. Wewnętrzny stopień zderzakowy (ogranicza skok nakładki do ~2.0 mm)
        difference() {
            translate([0, 0, 3.3])
                cylinder(d = inner_d + eps, h = 1.2);
            translate([0, 0, 3.3 - eps])
                cylinder(d = 16.0, h = 1.2 + 2 * eps);
        }

        // 3. 3-ramienna sprężyna spiralna płasko na stole Z = 0..spring_width (1.8 mm)
        linear_extrude(height = spring_width) {
            for (i = [0 : 2]) {
                rotate([0, 0, i * 120])
                    spiral_spring_arm_2d(
                        r_in  = hub_d / 2 - 0.2,
                        r_out = inner_d / 2 + 0.3,
                        thick = spring_thick
                    );
            }
        }

        // 4. Centralna piasta z gniazdem wciskowym na nakładkę przycisku
        difference() {
            cylinder(d = hub_d, h = hub_h);
            translate([0, 0, hub_h - 3.5])
                cylinder(d = pin_hole_d, h = 3.5 + eps);
        }
    }
}

module fidget_clicker_cap() {
    cap_d   = 17.6; // luz 0.8 mm na stronę w pierścieniu Ø 19.2 mm (brak ocierania!)
    cap_h   = 2.0;  // grubość kopułki
    pin_d   = 3.6 - 2 * clicker_cap_clearance; // 3.4 mm (ciasny wcisk w piastę Ø 3.6 mm)
    pin_len = 3.2;

    // Orientacja druku: płaska powierzchnia pod kciukiem na Z = 0 lub odwrotnie;
    // Druk trzpieniem w +Z daje gładką zaokrągloną powierzchnię na stole lub kopułką w +Z
    // Tutaj: podstawa kopułki na Z = 0, wklęsła strefa kciuka w +Z? Nie — trzpień na dole wymagałby podpór!
    // Dlatego w orientacji druku: góra kopułki leży na Z = 0 (płaski pierścień zewnętrzny), a trzpień rośnie w +Z (0 podpór!)
    difference() {
        union() {
            // Kopułka przycisku z dolną fazą 45° (bez efektu stopy słonia)
            cylinder(d1 = cap_d - 1.0, d2 = cap_d, h = 0.5 + eps);
            translate([0, 0, 0.5])
                cylinder(d = cap_d, h = cap_h - 0.5);

            // Trzpień wciskowy rosnący w +Z (z fazą prowadzącą 45° na czubku)
            translate([0, 0, cap_h - eps])
                cylinder(d = pin_d, h = pin_len - 0.5 + eps);
            translate([0, 0, cap_h + pin_len - 0.5])
                cylinder(d1 = pin_d, d2 = pin_d - 1.0, h = 0.5);
        }

        // 2 koncentryczne rowki sensoryczne pod kciuk na czole przycisku (Z = 0, szerokość 0.9 mm, gł. 0.45 mm)
        for (ring_d = [12.5, 7.5]) {
            translate([0, 0, -eps])
                difference() {
                    cylinder(d = ring_d + 0.9, h = 0.45 + eps);
                    translate([0, 0, -eps])
                        cylinder(d = ring_d - 0.9, h = 0.45 + 3 * eps);
                }
        }
    }
}

// =============================================================================
// CZĘŚCI WSPÓLNE: C1 (KOTWICA BRELOKA), C2 (OCZKO), C3 (NOSEK)
// =============================================================================

module keyring_anchor() {
    ear_center_y = keyring_bar_h + keyring_neck_h + keyring_ear_center_z;
    bar_z_offset = (keyring_bar_thick - keyring_thick) / 2;

    difference() {
        union() {
            translate([0, keyring_bar_h / 2, keyring_bar_thick / 2])
                hull() {
                    cube([keyring_bar_w - 1.6, keyring_bar_h - 1.6, keyring_bar_thick], center = true);
                    cube([keyring_bar_w, keyring_bar_h, keyring_bar_thick - 1.6], center = true);
                }

            translate([0, 0, bar_z_offset])
                linear_extrude(height = keyring_thick) {
                    translate([-keyring_neck_w / 2, keyring_bar_h - eps])
                        square([keyring_neck_w, keyring_neck_h + 1.0]);

                    hull() {
                        translate([-keyring_ear_w / 2, keyring_bar_h + keyring_neck_h])
                            square([keyring_ear_w, 0.8]);
                        translate([0, ear_center_y])
                            circle(r = keyring_ear_w / 2);
                    }
                }
        }

        translate([0, ear_center_y, -eps])
            cylinder(d = keyring_hole_d, h = keyring_bar_thick + 2 * eps);
        translate([0, ear_center_y, bar_z_offset - eps])
            cylinder(d1 = keyring_hole_d + 0.8, d2 = keyring_hole_d, h = 0.4 + eps);
        translate([0, ear_center_y, bar_z_offset + keyring_thick - 0.4])
            cylinder(d1 = keyring_hole_d, d2 = keyring_hole_d + 0.8, h = 0.4 + eps);
    }
}

module cat_eye() {
    cone_h = (eye_barb_d - eye_tip_d) / 2;
    cyl_h  = eye_barb_h - cone_h;
    cap_z  = eye_barb_h + eye_neck_h;

    union() {
        cylinder(d1 = eye_tip_d, d2 = eye_barb_d, h = cone_h + eps);
        translate([0, 0, cone_h])
            cylinder(d = eye_barb_d, h = cyl_h + eps);
        translate([0, 0, eye_barb_h])
            cylinder(d = eye_neck_d, h = eye_neck_h + eps);
        translate([0, 0, cap_z])
            intersection() {
                scale([1, 1, eye_cap_h / (eye_cap_d / 2)])
                    sphere(d = eye_cap_d);
                translate([-eye_cap_d, -eye_cap_d, 0])
                    cube([2 * eye_cap_d, 2 * eye_cap_d, eye_cap_h + 1]);
            }
    }
}

module cat_nose() {
    cone_h = (nose_barb_d - nose_tip_d) / 2;
    cyl_h  = nose_barb_h - cone_h;
    cap_z  = nose_barb_h + nose_neck_h;

    union() {
        cylinder(d1 = nose_tip_d, d2 = nose_barb_d, h = cone_h + eps);
        translate([0, 0, cone_h])
            cylinder(d = nose_barb_d, h = cyl_h + eps);
        translate([0, 0, nose_barb_h])
            cylinder(d = nose_neck_d, h = nose_neck_h + eps);
        translate([0, 0, cap_z])
            hull() {
                linear_extrude(height = nose_cap_h - 0.5)
                    cat_nose_2d(nose_w, nose_h, nose_fillet_r);
                translate([0, 0, nose_cap_h - 0.1])
                    linear_extrude(height = 0.1)
                        offset(delta = -0.45)
                            cat_nose_2d(nose_w, nose_h, nose_fillet_r);
            }
    }
}

// =============================================================================
// ZŁOŻENIA POGLĄDOWE I UKŁAD DO DRUKU
// =============================================================================

module hybrid_assembly(fidget_type = "spinner") {
    // Korpus TPU 95A
    color("LightSteelBlue", 0.94)
        cat_hybrid_body();

    // Kotwica breloka (PETG)
    color("DimGray")
        translate([0, keyring_pos_y + keyring_bar_thick / 2, hyb_head_z_top - hyb_crown_t - keyring_bar_h])
            rotate([90, 0, 0])
                keyring_anchor();

    // Oczy (czarne) i nosek (różowy)
    color("#222222")
        for (sx = [-1, 1]) {
            translate([sx * eye_pos_x, -17.5 + (eye_barb_h + eye_neck_h), eye_pos_z])
                rotate([90, 0, 0])
                    cat_eye();
        }
    color("HotPink")
        translate([0, -18.2 + (nose_barb_h + nose_neck_h), nose_pos_z])
            rotate([90, 0, 0])
                cat_nose();

    // Wybrany moduł fidget w brzuszku (Z_local = 8.5 mm zlicowane z Y = belly_flat_y = -20.5 mm)
    if (fidget_type == "spinner") {
        color("MediumSeaGreen")
            translate([0, belly_flat_y + fidget_module_thick, belly_slot_z])
                rotate([90, 0, 0])
                    fidget_spinner_dial();
    } else if (fidget_type == "clicker") {
        color("DarkOrange")
            translate([0, belly_flat_y + fidget_module_thick, belly_slot_z])
                rotate([90, 0, 0])
                    fidget_clicker_body();
        color("Gold")
            translate([0, belly_flat_y, belly_slot_z])
                rotate([-90, 0, 0])
                    fidget_clicker_cap();
    }
}

module print_plate_layout() {
    // Korpus TPU 95A
    color("LightSteelBlue")
        cat_hybrid_body();

    // Moduł A: Obrotowy dysk print-in-place (PETG)
    color("MediumSeaGreen")
        translate([46, 15, 0])
            fidget_spinner_dial();

    // Moduł B: Kliker (korpus PETG + nakładka PLA/PETG)
    color("DarkOrange")
        translate([46, -15, 0])
            fidget_clicker_body();
    color("Gold")
        translate([74, -15, 0])
            fidget_clicker_cap();

    // Wspólne akcesoria: kotwica, oczy, nosek
    color("DimGray")
        translate([74, 15, 0])
            keyring_anchor();
    color("#222222") {
        translate([68, 2, 0]) cat_eye();
        translate([78, 2, 0]) cat_eye();
    }
    color("HotPink")
        translate([88, 2, 0])
            cat_nose();
}

// =============================================================================
// WYBÓR TRYBU RENDEROWANIA (z opcjonalną kompensacją skurczu)
// =============================================================================

scale(shrinkage_compensation) {
    if (render_mode == "assembly_spinner") {
        hybrid_assembly("spinner");
    } else if (render_mode == "assembly_clicker") {
        hybrid_assembly("clicker");
    } else if (render_mode == "cross_section") {
        difference() {
            hybrid_assembly("clicker");
            translate([0, -50, -10])
                cube([50, 100, 80]);
        }
    } else if (render_mode == "print_plate") {
        print_plate_layout();
    } else if (render_mode == "body") {
        cat_hybrid_body();
    } else if (render_mode == "fidget_spinner") {
        fidget_spinner_dial();
    } else if (render_mode == "fidget_clicker_body") {
        fidget_clicker_body();
    } else if (render_mode == "fidget_clicker_cap") {
        fidget_clicker_cap();
    } else if (render_mode == "keyring_anchor") {
        keyring_anchor();
    } else if (render_mode == "eye") {
        cat_eye();
    } else if (render_mode == "nose") {
        cat_nose();
    }
}
