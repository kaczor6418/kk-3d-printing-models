// =============================================================================
// Compact Mochi Loaf Squishy Cat ("Kotek Pączek" v2) - Keychain & Stress Toy
// =============================================================================
// Specyfikacja: ./README.md
// Drukarka:     QIDI Max4 (dysza 0.4 mm)
// Materiały:    Korpus - TPU 95A | Kotwica breloka - PETG | Oczy/Nosek/Płytka - PLA/PETG
// Układ:        [0, 0, 0] = środek podstawy korpusu na stole roboczym (Z = 0)
//               X = szerokość, Y = długość (-Y przód / pyszczek, +Y tył / ogonek), Z = wysokość
// Ulepszenia v2 (antystresowe):
//   - Ścianka boczna 1.2 mm (3 obrysy 0.4 mm) -> ponad 2.3x bardziej miękka w TPU 95A
//   - Płynny obły profil „mochi” (bez ostrej krawędzi załamania, nawisy <= 40°)
//   - Lokalne wzmocnienie przedniej ścianki (1.6 mm) pod oczka i nosek
//   - Otwór odpowietrzający Ø 1.6 mm dla efektu „slow-rise”
//   - Przednie łapki („loaf paws”) i 3 kocie prążki sensoryczne na pleckach
//   - Pełniejsze uszy (R=2.5 mm) i niższe uszko breloka zlicowane z linią uszu
// =============================================================================

/* [Tryb podglądu i eksportu] */
render_mode = "assembly"; // [assembly, cross_section, print_plate, body, sensory_pad, keyring_anchor, eye, nose]

/* [Parametry drukarki i DFM (QIDI Max4)] */
nozzle_diameter        = 0.40;  // średnica dyszy [mm] (zalecana 0.4 mm)
shrinkage_compensation = 1.00;  // współczynnik kompensacji skurczu (1.00 dla TPU/PLA/PETG)
eps                    = 0.01;  // margines przenikania Boolean (bezpieczeństwo manifold)

// Dynamiczna kontrola rozdzielczości siatki (bez sztywnego globalnego $fn)
$fa = 6;
$fs = max(0.30, nozzle_diameter * 0.75);

/* [Parametry korpusu „Mochi” - TPU 95A] */
loaf_w               = 48.0;  // szerokość całkowita korpusu (X) [mm]
loaf_d               = 54.0;  // długość całkowita korpusu (Y) [mm]
loaf_dome_h          = 36.0;  // wysokość korpusu bez uszu (Z) [mm]
loaf_total_h         = 42.5;  // wysokość całkowita z uszami (Z) [mm]
loaf_wall_t          = 3 * nozzle_diameter; // 1.2 mm = 3 obrysy (miękkie boki do ugniatania)
loaf_face_wall_t     = 4 * nozzle_diameter; // 1.6 mm = lokalne wzmocnienie przodu pod oczka/nosek
loaf_crown_t         = 2.0;   // wzmocniona ścianka pod kotwicą breloka [mm]

mochi_bulge_z        = 12.0;  // wysokość maksymalnego obwodu profilu mochi [mm]
mochi_crown_r        = 7.5;   // promień płaskiej korony w osi X [mm]
ear_tip_r            = 2.5;   // pełniejsze, obłe czubki uszu [mm]

/* [Gniazdo dolne i płytka sensoryczna] */
pad_slot_d           = 24.0;  // średnica otworu dolnego w TPU [mm]
pad_groove_d         = 26.8;  // średnica wewnętrznego rowka retencyjnego w TPU [mm]
pad_groove_z_min     = 2.0;   // dolna wysokość rowka retencyjnego [mm]
pad_groove_z_max     = 4.2;   // górna wysokość rowka retencyjnego [mm]
pad_insert_clearance = 0.20;  // luz promieniowy płytki w gnieździe TPU [mm]
pad_base_h           = 2.0;   // grubość bazy płytki [mm]
pad_flange_h         = 1.2;   // wysokość walcowej części kołnierza płytki [mm]
pad_lead_h           = 1.2;   // wysokość stożka prowadzącego 45° [mm]
vent_hole_d          = 1.6;   // mniejszy otwór odpowietrzający dla efektu „slow-rise” [mm]

/* [Kotwica breloka - PETG] */
keyring_pos_y        = -3.5;  // przesunięcie osi breloka w osi Y [mm]
keyring_hole_d       = 4.5;   // średnica otworu na standardowe kółko metalowe [mm]
keyring_ring_wall    = 2.0;   // ścianka wokół otworu kółka (PETG 100% wypełnienia) [mm]
keyring_ear_w        = keyring_hole_d + 2 * keyring_ring_wall; // 8.5 mm
keyring_ear_center_z = 2.25;  // środek otworu nad szyjką (szczyt na +6.5 mm -> zlicowany z uszami!) [mm]
keyring_thick        = 3.2;   // grubość szyjki i uszka [mm]
keyring_neck_w       = 6.0;   // szerokość szyjki przechodzącej przez TPU [mm]
keyring_neck_h       = loaf_crown_t + 0.2; // 2.2 mm
keyring_bar_w        = 12.0;  // szerokość wewnętrznej poprzeczki kotwiącej [mm]
keyring_bar_h        = 3.0;   // wysokość poprzeczki kotwiącej [mm]
keyring_bar_thick    = 4.6;   // grubość poprzeczki kotwiącej [mm]
tpu_slot_clearance   = 0.10;  // luz na stronę w otworze TPU pod szyjkę PETG [mm]

/* [Oczy i nosek - PLA / PETG] */
eye_pos_x            = 8.5;   // rozstaw oczu od osi symetrii [mm]
eye_pos_z            = 19.0;  // wysokość oczu [mm]
eye_cap_d            = 6.5;   // średnica zewnętrzna kopułki oka [mm]
eye_cap_h            = 2.0;   // wystawanie kopułki oka [mm]
eye_neck_d           = 4.0;   // średnica szyjki oka [mm]
eye_neck_h           = 1.7;   // długość szyjki oka (dopasowana do wzmocnionej ścianki przodu) [mm]
eye_barb_d           = 5.4;   // średnica kołnierza kotwiącego („grzybka”) oka [mm]
eye_barb_h           = 1.8;   // wysokość kołnierza kotwiącego oka [mm]
eye_tip_d            = 3.2;   // płaski czubek grzybka do druku bez podpór [mm]

nose_pos_z           = 14.5;  // wysokość noska [mm]
nose_w               = 5.5;   // szerokość trójkątnego noska [mm]
nose_h               = 4.2;   // wysokość trójkątnego noska [mm]
nose_cap_h           = 1.5;   // wystawanie noska przed korpus [mm]
nose_fillet_r        = 1.0;   // promień zaokrąglenia naroży noska [mm]
nose_neck_d          = 3.2;   // średnica szyjki noska [mm]
nose_neck_h          = 1.7;   // długość szyjki noska [mm]
nose_barb_d          = 4.4;   // średnica kołnierza kotwiącego noska [mm]
nose_barb_h          = 1.6;   // wysokość kołnierza kotwiącego noska [mm]
nose_tip_d           = 2.6;   // płaski czubek grzybka noska [mm]

// =============================================================================
// FUNKCJE I POMOCNICZE MODUŁY GEOMETRYCZNE
// =============================================================================

// Płynny profil 2D „mochi” (r >= 0, z = 0..h) z dolnym skosem 40° (0 podpór)
// i płynnym łukiem C1 bez ostrej krawędzi załamania
function mochi_outer_points(r_max, h_dome, z_bulge, r_crown, steps = 28) =
    let(
        r_low_arc = 12.0,
        low_angle = 40.0, // maks. kąt nawisu 40° < 45°
        r_tan     = (r_max - r_low_arc) + r_low_arc * cos(low_angle),
        z_tan     = z_bulge - r_low_arc * sin(low_angle),
        r_base    = r_tan - z_tan * tan(low_angle),

        // Dolny łuk od kąta 40° do 0° (styczny do pionu w z_bulge)
        low_pts = [
            for (i = [0 : 10])
                let(a = low_angle * (1 - i / 10))
                [(r_max - r_low_arc) + r_low_arc * cos(a), z_bulge - r_low_arc * sin(a)]
        ],

        // Górna kopuła (od 0° do 90° - płynne przejście do płaskiej korony)
        top_pts = [
            for (i = [1 : steps])
                let(t = 90 * (i / steps))
                [r_crown + (r_max - r_crown) * cos(t), z_bulge + (h_dome - z_bulge) * sin(t)]
        ]
    )
    concat([[0, 0], [r_base, 0]], low_pts, top_pts, [[0, h_dome]]);

// Wewnętrzna komora powietrzna (ścianka boczna 1.2 mm, sklepienie <= 40° bez podpór)
function mochi_inner_points(r_max, h_ceil, z_bulge, wall_t, r_ceil = 9.0) =
    let(
        r_in_max  = r_max - wall_t,
        r_low_arc = 12.0 - wall_t,
        low_angle = 40.0,
        z_bot     = pad_groove_z_min,
        r_tan     = (r_in_max - r_low_arc) + r_low_arc * cos(low_angle),
        z_tan     = z_bulge - r_low_arc * sin(low_angle),
        r_bot     = r_tan - (z_tan - z_bot) * tan(low_angle),

        // Dolny łuk komory
        low_pts = [
            for (i = [0 : 8])
                let(a = low_angle * (1 - i / 8))
                [(r_in_max - r_low_arc) + r_low_arc * cos(a), z_bulge - r_low_arc * sin(a)]
        ],

        // Górna strefa przed stożkiem (z_bulge .. z_cone_start, zachowuje równą ściankę 1.2 mm)
        z_cone_start = 18.0,
        t_cone       = asin((z_cone_start - z_bulge) / (loaf_dome_h - z_bulge)),
        mid_pts = [
            for (i = [1 : 6])
                let(t = t_cone * (i / 6))
                [(mochi_crown_r + (r_max - mochi_crown_r) * cos(t)) - wall_t,
                 z_bulge + (loaf_dome_h - z_bulge) * sin(t)]
        ]
    )
    concat([[0, z_bot], [r_bot, z_bot]], low_pts, mid_pts, [[r_ceil, h_ceil], [0, h_ceil]]);

// Poziomy otwór z subtelnym górnym profilem teardrop (dla czystego druku w TPU)
module teardrop_hole_y(d, len) {
    r = d / 2;
    rotate([-90, 0, 0])
        linear_extrude(height = len)
            union() {
                circle(r = r);
                // Delikatny daszek 45° tylko u samej góry, aby szyjka trzymała ciasno po obwodzie
                polygon([
                    [-r * cos(45), -r * sin(45)],
                    [ r * cos(45), -r * sin(45)],
                    [0, -r / sin(45)]
                ]);
            }
}

// Kształt 2D zaokrąglonego trójkąta równoramiennego (czubkiem w dół) dla noska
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

// =============================================================================
// CZĘŚĆ M1-1: KORPUS GŁÓWNY „MOCHI” (TPU 95A)
// =============================================================================

module cat_loaf_outer_shell() {
    y_scale = loaf_d / loaf_w; // 54 / 48 = 1.125

    union() {
        // 1. Płynna bryła główna „mochi” (bez ostrej krawędzi na Z=18, nawisy <= 40°)
        scale([1.0, y_scale, 1.0])
            rotate_extrude(angle = 360)
                polygon(mochi_outer_points(loaf_w / 2, loaf_dome_h, mochi_bulge_z, mochi_crown_r));

        // 2. Pełniejsze, zaokrąglone uszy kotka (2x, symetryczne względem X = 0)
        for (sx = [-1, 1]) {
            hull() {
                translate([sx * 12.0, -5.5, 30.5])
                    scale([1.0, 0.78, 1.0])
                        sphere(r = 6.2);
                translate([sx * 14.2, -5.5, loaf_total_h - ear_tip_r])
                    sphere(r = ear_tip_r);
            }
        }

        // 3. Przednie łapki („loaf paws”) - ergonomiczne oparcie pod palce, nawisy <= 45°
        for (sx = [-1, 1]) {
            hull() {
                // Wtopienie łapki w dolną strefę tułowia (eliminuje nawis pod łapką)
                translate([sx * 9.5, -21.5, 4.5])
                    scale([3.6 / 3.0, 2.2 / 3.0, 2.2 / 3.0])
                        sphere(r = 3.0);
                // Miękka wypukła poduszka przedniej łapki (r=3.0 dla gładkiej siatki $fs)
                translate([sx * 10.2, -23.8, 7.2])
                    scale([4.2 / 3.0, 3.0 / 3.0, 2.7 / 3.0])
                        sphere(r = 3.0);
            }
        }

        // 4. Ogonek (płaskorzeźba na tylnej ściance +Y, bez nawisów > 45°)
        tail_pts = [
            [ 0.0, 25.0,  7.5],
            [ 5.5, 24.4,  9.2],
            [10.0, 22.5, 13.0],
            [11.0, 21.5, 17.5]
        ];
        for (i = [0 : len(tail_pts) - 2]) {
            hull() {
                translate(tail_pts[i])     sphere(r = 2.9);
                translate(tail_pts[i + 1]) sphere(r = 2.9);
            }
        }
    }
}

module cat_loaf_inner_cavity() {
    y_scale   = loaf_d / loaf_w;
    ceiling_z = loaf_dome_h - loaf_crown_t; // 34.0 mm
    face_extra = loaf_face_wall_t - loaf_wall_t; // +0.4 mm wzmocnienia od frontu (-Y)

    // Przesunięcie komory o +face_extra w osi Y wzmacnia przednią ściankę pyszczka (1.6 mm)
    // przy zachowaniu super miękkich boków 1.2 mm; od tyłu komora lekko ścięta w Y dla bezpiecznej ścianki pod prążkami
    intersection() {
        translate([0, face_extra / 2, 0])
            scale([1.0, (loaf_d - face_extra) / loaf_w, 1.0])
                rotate_extrude(angle = 360)
                    polygon(mochi_inner_points(loaf_w / 2, ceiling_z, mochi_bulge_z, loaf_wall_t));
        // Gwarancja min. ścianki z przodu (Y >= -(loaf_d/2 - loaf_face_wall_t))
        translate([-loaf_w, -(loaf_d / 2 - loaf_face_wall_t), 0])
            cube([2 * loaf_w, loaf_d, loaf_dome_h]);
    }
}

module cat_loaf_body() {
    difference() {
        cat_loaf_outer_shell();

        // 1. Wewnętrzna komora powietrzna
        cat_loaf_inner_cavity();

        // 2. Wgłębienia małżowin uszu (od frontu -Y, bez przebijania do komory)
        for (sx = [-1, 1]) {
            hull() {
                translate([sx * 12.2, -9.2, 33.2])
                    scale([1.0, 0.55, 1.0])
                        sphere(r = 2.6);
                translate([sx * 13.8, -7.8, loaf_total_h - 3.2])
                    sphere(r = 1.0);
            }
        }

        // 3. Delikatne rozdzielenie paluszków na przednich łapkach (2x2 rowki)
        for (sx = [-1, 1]) {
            for (dx = [-1.3, 1.3]) {
                hull() {
                    translate([sx * 10.2 + dx, -26.8, 6.2]) sphere(r = 0.45);
                    translate([sx * 10.2 + dx, -26.5, 8.2]) sphere(r = 0.45);
                }
            }
        }

        // 4. Wąsiki (2x2 rowki dopasowane do krzywizny policzków mochi)
        for (sx = [-1, 1]) {
            for (wz = [13.5, 16.2]) {
                t_w = asin((wz - mochi_bulge_z) / (loaf_dome_h - mochi_bulge_z));
                rw_x = mochi_crown_r + (loaf_w / 2 - mochi_crown_r) * cos(t_w);
                rw_y = rw_x * (loaf_d / loaf_w);
                w_pts = [
                    for (a = [26 : 8 : 50])
                        [sx * rw_x * sin(a), -(rw_y * cos(a) + 0.15), wz + (a - 38) * 0.03]
                ];
                for (i = [0 : len(w_pts) - 2]) {
                    hull() {
                        translate(w_pts[i])     sphere(r = 0.65);
                        translate(w_pts[i + 1]) sphere(r = 0.65);
                    }
                }
            }
        }

        // 5. Kocie prążki sensoryczne na pleckach (+Y) - 3 łukowe rowki pod kciuk (głębokość ~0.55 mm)
        // Umieszczone w strefie Z = 22..30 mm, gdzie ścianka nad stożkiem komory ma > 2.0 mm grubości
        stripe_zs = [22.5, 26.2, 29.8];
        for (sz = stripe_zs) {
            t_s = asin((sz - mochi_bulge_z) / (loaf_dome_h - mochi_bulge_z));
            r_x = mochi_crown_r + (loaf_w / 2 - mochi_crown_r) * cos(t_s);
            r_y = r_x * (loaf_d / loaf_w);
            // Łuk 7 punktów po obrysie plecków (+Y)
            stripe_pts = [
                for (a = [-24 : 8 : 24])
                    [r_x * sin(a), r_y * cos(a) + 0.35, sz]
            ];
            for (i = [0 : len(stripe_pts) - 2]) {
                hull() {
                    translate(stripe_pts[i])     sphere(r = 0.9);
                    translate(stripe_pts[i + 1]) sphere(r = 0.9);
                }
            }
        }

        // 6. Gniazdo dolne pod płytkę sensoryczną (Z = 0)
        translate([0, 0, -eps])
            cylinder(d = pad_slot_d, h = pad_groove_z_max + 2.0);
        translate([0, 0, pad_groove_z_min])
            cylinder(d = pad_groove_d, h = pad_groove_z_max - pad_groove_z_min + eps);
        translate([0, 0, pad_groove_z_max])
            cylinder(d1 = pad_groove_d, d2 = pad_slot_d, h = (pad_groove_d - pad_slot_d) / 2);

        // 7. Gniazdo górne pod kotwicę breloka (przelotowe do komory)
        translate([0, keyring_pos_y, loaf_dome_h - loaf_crown_t - 1.0])
            linear_extrude(height = loaf_crown_t + 2.0)
                square([
                    keyring_neck_w + 2 * tpu_slot_clearance,
                    keyring_thick  + 2 * tpu_slot_clearance
                ], center = true);

        // 8. Gniazda oczu (2x, profil teardrop dla czystego druku w TPU)
        for (sx = [-1, 1]) {
            translate([sx * eye_pos_x, -loaf_d / 2 - 1.0, eye_pos_z])
                teardrop_hole_y(d = eye_neck_d, len = 10.0);
        }

        // 9. Gniazdo noska (1x, profil teardrop)
        translate([0, -loaf_d / 2 - 1.0, nose_pos_z])
            teardrop_hole_y(d = nose_neck_d, len = 10.0);
    }
}

// =============================================================================
// CZĘŚĆ M1-2: DOLNA PŁYTKA SENSORYCZNA „PODUSZECZKA ŁAPKI” (PLA / PETG)
// Orientacja druku: strona z motywem łapki skierowana w +Z (0 podpór)
// =============================================================================

module sensory_pad_insert() {
    total_h  = pad_lead_h + pad_flange_h + pad_base_h; // 4.4 mm
    outer_d  = pad_slot_d - 2 * pad_insert_clearance;  // 23.6 mm
    flange_d = pad_groove_d - 2 * pad_insert_clearance; // 26.4 mm
    dish_d   = outer_d - 4.0; // 19.6 mm (zostawia pierścień oporowy 2.0 mm)
    dish_dep = 0.8;

    difference() {
        union() {
            // 1. Stożek prowadzący 45° leżący na Z = 0
            cylinder(d1 = outer_d, d2 = flange_d, h = pad_lead_h + eps);

            // 2. Walec kołnierza zatrzaskowego
            translate([0, 0, pad_lead_h])
                cylinder(d = flange_d, h = pad_flange_h + eps);

            // 3. Baza dysku
            translate([0, 0, pad_lead_h + pad_flange_h])
                cylinder(d = outer_d, h = pad_base_h);
        }

        // 4. Zagłębienie miseczkowe pod poduszeczki łapki
        translate([0, 0, total_h - dish_dep])
            cylinder(d = dish_d, h = dish_dep + eps);

        // 5. Otwór odpowietrzający Ø 1.6 mm („slow-rise” squishy)
        translate([0, -2.0, -eps])
            cylinder(d = vent_hole_d, h = total_h + 2 * eps);
    }

    // 6. Wypukłe poduszeczki łapki („toe beans”) zlicowane z Z = total_h
    difference() {
        union() {
            translate([0, -2.0, total_h - dish_dep])
                scale([4.25, 3.5, dish_dep])
                    sphere(r = 1);

            toe_angles = [-54, -18, 18, 54];
            for (a = toe_angles) {
                translate([6.8 * sin(a), -2.0 + 6.8 * cos(a), total_h - dish_dep])
                    scale([1.8, 1.8, dish_dep])
                        sphere(r = 1);
            }
        }
        translate([-dish_d, -dish_d, -5.0])
            cube([2 * dish_d, 2 * dish_d, 5.0 + total_h - dish_dep]);
        translate([0, -2.0, -eps])
            cylinder(d = vent_hole_d, h = total_h + 2 * eps);
    }
}

// =============================================================================
// CZĘŚĆ C1: KOTWICA BRELOKA (PETG) - kompaktowe uszko zlicowane z linią uszu
// Orientacja druku: leży płasko na stole (warstwy wzdłuż obrysu otworu na kółko)
// =============================================================================

module keyring_anchor() {
    ear_center_y = keyring_bar_h + keyring_neck_h + keyring_ear_center_z;
    bar_z_offset = (keyring_bar_thick - keyring_thick) / 2;

    difference() {
        union() {
            // 1. Poprzeczka kotwiąca (T-bar) z fazami 0.8 mm na krawędziach
            translate([0, keyring_bar_h / 2, keyring_bar_thick / 2])
                hull() {
                    cube([keyring_bar_w - 1.6, keyring_bar_h - 1.6, keyring_bar_thick], center = true);
                    cube([keyring_bar_w, keyring_bar_h, keyring_bar_thick - 1.6], center = true);
                }

            // 2. Szyjka + niskoprofilowe uszko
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

        // 3. Otwór przelotowy na standardowe metalowe kółko Ø 4.5 mm + fazy 0.4 mm
        translate([0, ear_center_y, -eps])
            cylinder(d = keyring_hole_d, h = keyring_bar_thick + 2 * eps);
        translate([0, ear_center_y, bar_z_offset - eps])
            cylinder(d1 = keyring_hole_d + 0.8, d2 = keyring_hole_d, h = 0.4 + eps);
        translate([0, ear_center_y, bar_z_offset + keyring_thick - 0.4])
            cylinder(d1 = keyring_hole_d, d2 = keyring_hole_d + 0.8, h = 0.4 + eps);
    }
}

// =============================================================================
// CZĘŚĆ C2: OCZKO WCISKANE (PLA / PETG) - drukuj 2 szt.
// =============================================================================

module cat_eye() {
    cone_h = (eye_barb_d - eye_tip_d) / 2; // 1.1 mm (kąt 45°)
    cyl_h  = eye_barb_h - cone_h;          // 0.7 mm
    cap_z  = eye_barb_h + eye_neck_h;      // 3.5 mm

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

// =============================================================================
// CZĘŚĆ C3: NOSEK WCISKANY (PLA / PETG)
// =============================================================================

module cat_nose() {
    cone_h = (nose_barb_d - nose_tip_d) / 2; // 0.9 mm (kąt 45°)
    cyl_h  = nose_barb_h - cone_h;           // 0.7 mm
    cap_z  = nose_barb_h + nose_neck_h;      // 3.3 mm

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
// ZŁOŻENIE POGLĄDOWE I UKŁAD DO DRUKU
// =============================================================================

module full_assembly() {
    // Korpus (TPU 95A)
    color("Bisque", 0.94)
        cat_loaf_body();

    // Dolna płytka sensoryczna (PLA/PETG)
    pad_total_h = pad_lead_h + pad_flange_h + pad_base_h;
    color("LightCoral")
        translate([0, 0, pad_total_h])
            rotate([180, 0, 0])
                sensory_pad_insert();

    // Kotwica breloka (PETG)
    color("DimGray")
        translate([0, keyring_pos_y + keyring_bar_thick / 2, loaf_dome_h - loaf_crown_t - keyring_bar_h])
            rotate([90, 0, 0])
                keyring_anchor();

    // Oczy (PLA/PETG - czarne)
    t_eye = asin((eye_pos_z - mochi_bulge_z) / (loaf_dome_h - mochi_bulge_z));
    r_eye_x = mochi_crown_r + (loaf_w / 2 - mochi_crown_r) * cos(t_eye);
    r_eye_y = r_eye_x * (loaf_d / loaf_w);
    eye_mount_y = -r_eye_y * sqrt(1 - pow(eye_pos_x / r_eye_x, 2));
    color("#222222")
        for (sx = [-1, 1]) {
            translate([sx * eye_pos_x, eye_mount_y + (eye_barb_h + eye_neck_h), eye_pos_z])
                rotate([90, 0, 0])
                    cat_eye();
        }

    // Nosek (PLA/PETG - różowy)
    t_nose = asin((nose_pos_z - mochi_bulge_z) / (loaf_dome_h - mochi_bulge_z));
    r_nose_x = mochi_crown_r + (loaf_w / 2 - mochi_crown_r) * cos(t_nose);
    nose_mount_y = -r_nose_x * (loaf_d / loaf_w);
    color("HotPink")
        translate([0, nose_mount_y + (nose_barb_h + nose_neck_h), nose_pos_z])
            rotate([90, 0, 0])
                cat_nose();
}

module print_plate_layout() {
    color("Bisque")
        cat_loaf_body();

    color("LightCoral")
        translate([45, 0, 0])
            sensory_pad_insert();

    color("DimGray")
        translate([45, 24, 0])
            keyring_anchor();

    color("#222222") {
        translate([38, -22, 0]) cat_eye();
        translate([50, -22, 0]) cat_eye();
    }

    color("HotPink")
        translate([62, -22, 0])
            cat_nose();
}

// =============================================================================
// WYBÓR TRYBU RENDEROWANIA (z opcjonalną kompensacją skurczu)
// =============================================================================

scale(shrinkage_compensation) {
    if (render_mode == "assembly") {
        full_assembly();
    } else if (render_mode == "cross_section") {
        difference() {
            full_assembly();
            translate([0, -50, -10])
                cube([50, 100, 80]);
        }
    } else if (render_mode == "print_plate") {
        print_plate_layout();
    } else if (render_mode == "body") {
        cat_loaf_body();
    } else if (render_mode == "sensory_pad") {
        sensory_pad_insert();
    } else if (render_mode == "keyring_anchor") {
        keyring_anchor();
    } else if (render_mode == "eye") {
        cat_eye();
    } else if (render_mode == "nose") {
        cat_nose();
    }
}
