// ============================================================================
// MODUŁOWY KLOSZ LED DO NADSTAWKI CARBON CNZ 17 P3 (WERSJA BIUROWA - 4 SEGMENTY)
// 4 segmenty po 417 mm (druk po skosie 45 st. na QIDI Max4 390x390 mm) = tylko 3 łączenia
// Druk 100% na płasko bez podpór, bez osobnych klipsów, pasków i bez odkręcania śrub M6
// Zoptymalizowany pod dyszę 0.6 mm i zmierzoną blachę 1.01 mm (QIDI Max4)
// ============================================================================

/* [1. Wybór części i orientacja] */
// Wybierz część do podglądu lub eksportu STL/3MF (automatycznie obrócone o 45 st. na stół 390x390):
// - "segment_left"  -> wydrukuj 1x (lewy skrajny: prosty lewy koniec, bez 1. tylnego zaczepu pod włącznik)
// - "segment_mid"   -> wydrukuj 2x (środkowe: zakładka 45 st. z obu stron, 4+4 zaczepy)
// - "segment_right" -> wydrukuj 1x (prawy skrajny: zakładka 45 st. z lewej, prosty prawy koniec)
part = "segment_left"; // [segment_left, segment_mid, segment_right, test_slice, assembly_preview]

// true = orientacja gotowa do druku na płasko bez podpór na stole QIDI Max4
print_orientation = true;

/* [2. Parametry drukarki QIDI Max4 i materiału] */
nozzle_diameter        = 0.6;    // [0.2, 0.4, 0.6] Domyślnie dysza 0.6 mm
shrinkage_compensation = 1.000;  // 1.000 dla PETG, ~1.004-1.006 dla ABS/ASA

/* [3. Wymiary wnęki Carbon CNZ 17 P3 (mm)] */
channel_length         = 1670.0; // Długość całkowita wewnętrzna wnęki
channel_depth          = 19.28;  // Głębokość od dolnej krawędzi blachy do sufitu z LED
channel_top_ext_w      = 75.0;   // Szerokość zewnętrzna przy górnej krawędzi (zmierzona)
channel_bot_ext_w      = 75.4;   // Szerokość zewnętrzna przy dolnej krawędzi (Z = 0, zmierzona)
sheet_thickness        = 1.01;   // Zmierzone suwmiarką (blacha wraz z farbą proszkową)

/* [4. Poziome śruby M6 na końcach wnęki (tylko do podglądu kolizji)] */
bolt_pitch             = 55.0;   // Rozstaw osiowy śrub (49.5 mm między gwintami + 5.5 mm)
bolt_bottom_z          = 6.35;   // Wysokość od dolnej krawędzi wnęki do początku gwintu
bolt_measured_d        = 5.5;    // Zmierzona średnica gwintu (M6)
bolt_protrusion        = 11.0;   // Wysunięcie gwintu ze ścianki czołowej do wnętrza
factory_nut_h          = 5.0;    // Grubość fabrycznej nakrętki M6 przy ściance bocznej

/* [5. Parametry klosza i zintegrowanych zaczepów (mm)] */
num_segments            = 4;     // 4 segmenty po 417 mm (druk po skosie 45 st. na QIDI Max4 390x390)
assembly_axial_play     = 2.0;   // Łączny luz montażowy i dylatacyjny wzdłuż 1670 mm
diffuser_bottom_t       = 0.30;  // Grubość dna świecącego (1 pojedyncza warstwa 0.30 mm dla maks. światła)
clip_base_t             = 1.80;  // Wzmocniona podstawa pod zaczepami (6x warstwa 0.30 mm)
clip_hook_h             = 12.0;  // Wysokość wewnętrznej ścianki i zewnętrznych zaczepów
sheet_slot_clearance    = 0.20;  // Luz szczeliny prowadzącej ponad grubość blachy
clip_pinch_interference = 0.15;  // Przetestowany wcisk garbika (pewny chwyt bez pękania warstw)

/* [6. Rozmieszczenie zewnętrznych zaczepów (mm)] */
num_tabs_per_side       = 4;     // 4 zaczepy na stronę przy 417 mm (lewy tył: 3 szt., omija włącznik)
clip_tab_len            = 36.0;  // Długość pojedynczego zewnętrznego zaczepu
clip_tab_margin         = 20.0;  // Odstęp od końców segmentu (omija zewnętrzne wsporniki/śruby nadstawki)
rear_wire_cutout_len    = 20.0;  // Przerwa w tylnym kołnierzu wewnętrznym na dziurkę na przewody (lewy segment)

/* [7. Zintegrowana zakładka skośna 45 st. na łączeniach segmentów (mm)] */
scarf_joint_h           = 2.40;  // Wysokość skośnej zakładki (8x warstwa 0.30 mm, druk 45 st. bez podpór)

/* [Hidden] */
eps = 0.01; // Margines przenikania dla bezpieczeństwa operacji Boolean (manifold safety)

// Dynamiczna rozdzielczość łuków zależna od wybranej dyszy
$fa = 5;
$fs = (nozzle_diameter <= 0.25) ? 0.25 : ((nozzle_diameter <= 0.45) ? 0.4 : 0.6);

// ============================================================================
// WYMIARY POCHODNE (DOPASOWANE DO WIELOKROTNOŚCI ŚCIEŻKI DYSZY)
// ============================================================================

line_width          = nozzle_diameter * 1.05;               // 0.63 mm dla dyszy 0.6 mm
diffuser_perimeters = (nozzle_diameter >= 0.6) ? 2 : 3;
diffuser_wall       = diffuser_perimeters * line_width;     // 1.26 mm dla dyszy 0.6 mm
clip_outer_arm_w    = max(1.8, 3 * line_width);             // 1.89 mm (3 obrysy dla 0.6 mm)

// Kąt rozwarcia ścianek wnęki (75.0 mm u góry -> 75.4 mm na dole przy głębokości 19.28 mm)
wall_slope          = ((channel_bot_ext_w - channel_top_ext_w) / 2) / channel_depth;

// Geometria szczeliny zaczepu
sheet_slot_w        = sheet_thickness + sheet_slot_clearance;          // 1.21 mm
clip_tooth_depth    = sheet_slot_clearance + clip_pinch_interference;  // 0.35 mm -> prześwit 0.86 mm
slot_outer_x_z0     = channel_bot_ext_w / 2;                           // 37.70 mm
slot_inner_x_z0     = slot_outer_x_z0 - sheet_slot_w;                  // 36.49 mm
inner_wall_in_x_z0  = slot_inner_x_z0 - diffuser_wall;                 // 35.23 mm (światło 70.46 mm)

// Długość 1 segmentu (4 sztuki po 417 mm = 1668 mm przy prostych końcach skrajnych)
segment_len         = (channel_length - assembly_axial_play) / num_segments;
bolt_center_z       = bolt_bottom_z + bolt_measured_d / 2;

// Diagnostyka w konsoli OpenSCAD
echo(str("=== PARAMETRY FINALNE (dysza ", nozzle_diameter, " mm | blacha ", sheet_thickness, " mm) ==="));
echo(str("Segmenty: 1x left + ", num_segments - 2, "x mid + 1x right = ", num_segments, " x ", segment_len, " mm (lacznie ", num_segments * segment_len, " mm)"));
echo(str("Obrys po skosie 45 st.: ~", round((segment_len + scarf_joint_h + 2 * (slot_outer_x_z0 + clip_outer_arm_w)) / sqrt(2)), " x ", round((segment_len + scarf_joint_h + 2 * (slot_outer_x_z0 + clip_outer_arm_w)) / sqrt(2)), " mm (stol 390x390)"));
echo(str("Szerokosc swietlna wewnatrz: ", 2 * inner_wall_in_x_z0, " mm | Dno: ", diffuser_bottom_t, " mm"));
echo(str("Zaczepy: ", num_tabs_per_side, " x ", clip_tab_len, " mm / strone (lewy tyl: ", num_tabs_per_side - 1, " szt.) | Szczelina: ", sheet_slot_w, " mm | Zacisk: ", sheet_slot_w - clip_tooth_depth, " mm"));

// ============================================================================
// PROFILE 2D (PŁASZCZYZNA X-Z: X = SZEROKOŚĆ, Z = WYSOKOŚĆ, Z=0 KRAWĘDŹ BLACHY)
// ============================================================================

// Prawa wewnętrzna ścianka ciągła (biegnie wzdłuż całej długości segmentu -> zero szpar bocznych)
module inner_wall_right_2d() {
    inner_top_out = slot_inner_x_z0 - clip_hook_h * wall_slope;
    inner_top_in  = inner_wall_in_x_z0 - clip_hook_h * wall_slope;
    step_t        = clip_base_t - diffuser_bottom_t;

    union() {
        // Pionowa ścianka przy samej blasze (1.26 mm = 2 obrysy)
        polygon(points = [
            [slot_inner_x_z0,                                     -clip_base_t],
            [slot_inner_x_z0,                                      0.0],
            [slot_inner_x_z0 - (clip_hook_h - 1.5) * wall_slope,   clip_hook_h - 1.5],
            [inner_top_out - 0.50,                                 clip_hook_h],
            [inner_top_in,                                         clip_hook_h],
            [inner_wall_in_x_z0,                                   0.0],
            [inner_wall_in_x_z0,                                  -clip_base_t]
        ]);
        // Wzmocniona stopka (1.80 mm) z fazą 45 st. przechodzącą w cienkie dno 0.90 mm
        polygon(points = [
            [slot_inner_x_z0,                    -clip_base_t],
            [slot_inner_x_z0,                     0.0],
            [inner_wall_in_x_z0,                  0.0],
            [inner_wall_in_x_z0 - step_t,        -clip_base_t + diffuser_bottom_t],
            [inner_wall_in_x_z0 - step_t,        -clip_base_t]
        ]);
    }
}

// Bazowy przekrój ciągłego koryta klosza (dno 0.90 mm + wzmocnione stopki + ścianki wewnętrzne)
module diffuser_core_2d() {
    union() {
        polygon(points = [
            [ inner_wall_in_x_z0 + eps, -clip_base_t + diffuser_bottom_t],
            [ inner_wall_in_x_z0 + eps, -clip_base_t],
            [-(inner_wall_in_x_z0 + eps), -clip_base_t],
            [-(inner_wall_in_x_z0 + eps), -clip_base_t + diffuser_bottom_t]
        ]);
        inner_wall_right_2d();
        mirror([1, 0, 0]) inner_wall_right_2d();
    }
}

// Jednolita maska Y-Z z opcjonalnym ścięciem 45 st. na lewym/prawym końcu
// Skrajne końce lampy są proste (dochodzą na styk do obudowy), łączenia mają zakładkę 45 st.
module segment_scarf_mask_3d(length, left_scarf = true, right_scarf = true) {
    z_sc  = -clip_base_t + scarf_joint_h;
    z_hi  = clip_hook_h + 2.0;
    y_l   = left_scarf  ? scarf_joint_h : 0.0;
    y_r   = right_scarf ? (length + scarf_joint_h) : length;

    rotate([90, 0, 90])
        linear_extrude(height = channel_bot_ext_w + 10.0, center = true)
            polygon(points = [
                [0.0,    -clip_base_t],
                [length, -clip_base_t],
                [y_r,     z_sc],
                [y_r,     z_hi],
                [y_l,     z_hi],
                [y_l,     z_sc]
            ]);
}

// Pogrubienie samego dna do wysokości zakładki 45 st. tylko na końcach ze ścięciem
module floor_scarf_reinforce_3d(length, left_scarf = true, right_scarf = true) {
    z0        = -clip_base_t;
    z1        = z0 + diffuser_bottom_t;
    z2        = z0 + scarf_joint_h;
    ramp      = scarf_joint_h - diffuser_bottom_t;
    lip_top_w = 2 * line_width;
    w         = 2 * (slot_inner_x_z0 - eps);

    rotate([90, 0, 90])
        linear_extrude(height = w, center = true)
            union() {
                if (left_scarf) {
                    polygon(points = [
                        [0.0,                              z0],
                        [scarf_joint_h + lip_top_w + ramp, z0],
                        [scarf_joint_h + lip_top_w + ramp, z1],
                        [scarf_joint_h + lip_top_w,        z2],
                        [scarf_joint_h,                    z2]
                    ]);
                }
                if (right_scarf) {
                    polygon(points = [
                        [length + scarf_joint_h - lip_top_w - ramp, z0],
                        [length,                                    z0],
                        [length + scarf_joint_h,                    z2],
                        [length + scarf_joint_h - lip_top_w,        z2],
                        [length + scarf_joint_h - lip_top_w - ramp, z1]
                    ]);
                }
            }
}

// Zewnętrzne ramię zatrzasku (występuje w 3 strefach po 36 mm na stronę dla łatwego wpinania)
module outer_clip_tab_right_2d() {
    lead_h   = 2.2;
    lead_out = 0.90;
    tooth_z  = clip_hook_h * 0.62;
    tooth_h  = 2.0;

    outer_top_x = slot_outer_x_z0 - clip_hook_h * wall_slope;

    union() {
        // Zewnętrzne ramię sprężyste (1.89 mm = 3 obrysy) z garbikiem dociskowym
        polygon(points = [
            [slot_outer_x_z0 + clip_outer_arm_w,                     -clip_base_t],
            [slot_outer_x_z0 + clip_outer_arm_w,                      0.0],
            [outer_top_x + clip_outer_arm_w,                          clip_hook_h],
            [outer_top_x + lead_out,                                  clip_hook_h],
            [slot_outer_x_z0 - (clip_hook_h - lead_h) * wall_slope,   clip_hook_h - lead_h],
            [slot_outer_x_z0 - (tooth_z + tooth_h) * wall_slope,      tooth_z + tooth_h],
            [slot_outer_x_z0 - tooth_z * wall_slope - clip_tooth_depth, tooth_z],
            [slot_outer_x_z0 - (tooth_z - tooth_h) * wall_slope,      tooth_z - tooth_h],
            [slot_outer_x_z0,                                         0.0],
            [slot_outer_x_z0,                                        -clip_base_t]
        ]);
        // Mostek pod krawędzią blachy (1.80 mm) łączący ramię zewnętrzne ze ścianką wewnętrzną
        polygon(points = [
            [slot_outer_x_z0 + clip_outer_arm_w, -clip_base_t],
            [slot_outer_x_z0 + clip_outer_arm_w,  0.0],
            [slot_inner_x_z0 - eps,               0.0],
            [slot_inner_x_z0 - eps,              -clip_base_t]
        ]);
    }
}

module outer_clip_tabs_pair_2d() {
    outer_clip_tab_right_2d();
    mirror([1, 0, 0]) outer_clip_tab_right_2d();
}

// ============================================================================
// MODUŁY 3D (UKŁAD MONTAŻOWY: X = SZEROKOŚĆ, Y = DŁUGOŚĆ, Z = WYSOKOŚĆ)
// ============================================================================

module diffuser_segment(length = segment_len, left_scarf = true, right_scarf = true, rear_skip_first_tab = false, rear_collar_cutout = 0) {
    // Równomierne rozmieszczenie N zewnętrznych zaczepów na przedniej ściance (+X)
    usable_span = length - 2 * clip_tab_margin - clip_tab_len;
    front_tabs  = (usable_span >= (num_tabs_per_side - 1) * (clip_tab_len + 10) && num_tabs_per_side >= 2)
        ? [for (i = [0 : num_tabs_per_side - 1]) clip_tab_margin + i * usable_span / (num_tabs_per_side - 1)]
        : [(length - min(clip_tab_len, length)) / 2];

    // Na tylnej ściance (-X) w lewym segmencie pomijamy 1. zaczep (zostają 3 symetryczne z przednimi,
    // a cała strefa 0..133 mm z kablami i włącznikiem 58..83 mm jest całkowicie wolna)
    rear_tabs = (rear_skip_first_tab && len(front_tabs) > 1)
        ? [for (i = [1 : len(front_tabs) - 1]) front_tabs[i]]
        : front_tabs;

    eff_tab_len = min(clip_tab_len, length);
    step_t      = clip_base_t - diffuser_bottom_t;

    union() {
        // 1. Ciągłe koryto + zakładka 45 st. (z opcjonalną przerwą w tylnym kołnierzu na przewody)
        difference() {
            intersection() {
                segment_scarf_mask_3d(length, left_scarf, right_scarf);
                union() {
                    rotate([90, 0, 0])
                        translate([0, 0, -(length + scarf_joint_h + 1.0)])
                            linear_extrude(height = length + scarf_joint_h + 2.0)
                                diffuser_core_2d();
                    if (left_scarf || right_scarf)
                        floor_scarf_reinforce_3d(length, left_scarf, right_scarf);
                }
            }
            if (rear_collar_cutout > 0) {
                // Wycięcie tylnego wewnętrznego kołnierza (-X) od Y=0 do Y=rear_collar_cutout;
                // płaskie dno 0.30 mm zostaje nietknięte na całej szerokości.
                cut_w = diffuser_wall + step_t + 1.0;
                translate([-slot_inner_x_z0 - 1.0, -eps, -clip_base_t + diffuser_bottom_t])
                    cube([cut_w, rear_collar_cutout + eps, clip_hook_h + clip_base_t + 2.0]);
            }
        }

        // 2a. Zewnętrzne zaczepy na przedniej ściance (+X)
        for (ty = front_tabs) {
            translate([0, ty, 0])
                rotate([90, 0, 0])
                    translate([0, 0, -eff_tab_len])
                        linear_extrude(height = eff_tab_len)
                            outer_clip_tab_right_2d();
        }

        // 2b. Zewnętrzne zaczepy na tylnej ściance (-X)
        for (ty = rear_tabs) {
            translate([0, ty, 0])
                rotate([90, 0, 0])
                    translate([0, 0, -eff_tab_len])
                        linear_extrude(height = eff_tab_len)
                            mirror([1, 0, 0]) outer_clip_tab_right_2d();
        }
    }
}

// ============================================================================
// PODGLĄD ZŁOŻENIA W WIRTUALNEJ WNĘCE
// ============================================================================

module preview_channel_ghost(len = 420) {
    %color([0.35, 0.35, 0.38, 0.30]) {
        translate([-channel_bot_ext_w / 2, -sheet_thickness, 0])
            cube([channel_bot_ext_w, sheet_thickness, channel_depth + sheet_thickness]);

        rotate([90, 0, 0])
            translate([0, 0, -len])
                linear_extrude(height = len)
                    difference() {
                        polygon([
                            [ channel_top_ext_w / 2, channel_depth + sheet_thickness],
                            [ channel_bot_ext_w / 2, 0],
                            [-channel_bot_ext_w / 2, 0],
                            [-channel_top_ext_w / 2, channel_depth + sheet_thickness]
                        ]);
                        polygon([
                            [ channel_top_ext_w / 2 - sheet_thickness, channel_depth],
                            [ channel_bot_ext_w / 2 - sheet_thickness, -eps],
                            [-(channel_bot_ext_w / 2 - sheet_thickness), -eps],
                            [-(channel_top_ext_w / 2 - sheet_thickness), channel_depth]
                        ]);
                    }
    }

    // Fabryczne śruby i nakrętki M6 (zostają nietknięte, klosz mija je dołem i bokami)
    %color([0.75, 0.75, 0.80, 0.85])
        for (sx = [-1, 1]) {
            translate([sx * bolt_pitch / 2, 0, bolt_center_z])
                rotate([-90, 0, 0]) {
                    cylinder(d = bolt_measured_d, h = bolt_protrusion);
                    cylinder(d = 11.4, h = factory_nut_h, $fn = 6);
                }
        }
}

module assembly_preview() {
    // Podgląd 3 segmentów w realnej skali: lewy (przy włączniku) + środkowy + prawy (skrajny)
    demo_len = segment_len;
    preview_channel_ghost(3 * demo_len);

    // Orientacyjny zarys włącznika łańcuszkowego na tylnej ściance (-X, Y = 58..83 mm)
    %color([0.9, 0.25, 0.2, 0.5])
        translate([-(channel_bot_ext_w / 2 + 12.0), 58.0, 0.0])
            cube([12.0, 25.0, 18.0]);

    color([0.92, 0.96, 1.0, 0.78]) {
        diffuser_segment(length = demo_len, left_scarf = false, right_scarf = true,  rear_skip_first_tab = true, rear_collar_cutout = rear_wire_cutout_len);
        translate([0, demo_len + 0.05, 0])
            diffuser_segment(length = demo_len, left_scarf = true,  right_scarf = true,  rear_skip_first_tab = false);
        translate([0, 2 * (demo_len + 0.05), 0])
            diffuser_segment(length = demo_len, left_scarf = true,  right_scarf = false, rear_skip_first_tab = false);
    }
}

// ============================================================================
// WYBÓR CZĘŚCI I ORIENTACJA PO SKOSIE 45 ST. POD STÓŁ QIDI MAX4 (390 x 390 mm)
// ============================================================================

scale([shrinkage_compensation, shrinkage_compensation, shrinkage_compensation]) {
    if (part == "segment_left") {
        if (print_orientation)
            rotate([0, 0, 45])
                translate([0, -segment_len / 2, clip_base_t])
                    diffuser_segment(length = segment_len, left_scarf = false, right_scarf = true, rear_skip_first_tab = true, rear_collar_cutout = rear_wire_cutout_len);
        else
            diffuser_segment(length = segment_len, left_scarf = false, right_scarf = true, rear_skip_first_tab = true, rear_collar_cutout = rear_wire_cutout_len);
    }
    else if (part == "segment_mid") {
        if (print_orientation)
            rotate([0, 0, 45])
                translate([0, -segment_len / 2, clip_base_t])
                    diffuser_segment(length = segment_len, left_scarf = true, right_scarf = true, rear_skip_first_tab = false);
        else
            diffuser_segment(length = segment_len, left_scarf = true, right_scarf = true, rear_skip_first_tab = false);
    }
    else if (part == "segment_right") {
        if (print_orientation)
            rotate([0, 0, 45])
                translate([0, -segment_len / 2, clip_base_t])
                    diffuser_segment(length = segment_len, left_scarf = true, right_scarf = false, rear_skip_first_tab = false);
        else
            diffuser_segment(length = segment_len, left_scarf = true, right_scarf = false, rear_skip_first_tab = false);
    }
    else if (part == "test_slice") {
        if (print_orientation)
            translate([0, -22.5, clip_base_t])
                diffuser_segment(length = 45.0, left_scarf = true, right_scarf = true, rear_skip_first_tab = false);
        else
            diffuser_segment(length = 45.0, left_scarf = true, right_scarf = true, rear_skip_first_tab = false);
    }
    else if (part == "assembly_preview") {
        assembly_preview();
    }
}
