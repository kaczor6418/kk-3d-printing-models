// ============================================================================
// QIDI BOX HUB - DUAL BOWDEN LOCK CLIP (WERSJA WZMOCNIONA, BEZ NAPISU "MSCNC")
// 1:1 geometria z mscnc-qidiboxhubbowdenclipdual.step, ale pełne 1.60 mm grubości
// zamiast 0.85 mm osłabionego wygrawerowanym napisem.
// Druk 2x na jednym stole (pełny komplet na 4 porty huba QIDI Box).
// ============================================================================

/* [Ustawienia] */
count = 2; // [1, 2] 2 sztuki zabezpieczają wszystkie 4 porty huba QIDI Box

/* [Wymiary z oryginalnego STEP (mm)] */
collet_pitch   = 8.0;     // Rozstaw osi 2 sąsiednich złączek (X = -4.0 i +4.0)
collet_r       = 3.375;   // Promień szyjki złączki (d = 6.75 mm)
outer_r        = 5.5;     // Zewnętrzny promień pierścienia obejmy
mouth_w        = 6.0;     // Szerokość wlotu zatrzasku (X = 1.0..7.0 oraz -7.0..-1.0)
body_half_w    = 7.5;     // Połowa szerokości tylnej części (całość 15.0 mm)
back_y         = -12.243; // Tylna krawędź uchwytu
fillet_y       = -6.325;  // Oś wklęsłego łuku przejściowego (r = 5.5 styczny do X=7.5 i outer_r)
base_t         = 1.60;    // Pełna grubość płytki blokującej (bez wgłębienia na napis!)
grip_h         = 5.60;    // Całkowita wysokość tylnego uchwytu do palców
grip_t         = 2.00;    // Grubość tylnej ścianki uchwytu (Y = -12.243 .. -10.243)

$fn = 64;

module clip_base_2d() {
    difference() {
        union() {
            // Tylna prostokątna część bazy + strefa przejściowa
            translate([-body_half_w, back_y])
                square([2 * body_half_w, abs(back_y) + 1.8]);

            // Dwa zewnętrzne pierścienie obejmujące złączki
            for (sx = [-1, 1]) {
                translate([sx * collet_pitch / 2, 0])
                    circle(r = outer_r);
            }
        }

        // Boczne wklęsłe łuki przejściowe (r = 5.5, dokładnie jak w STEP)
        for (sx = [-1, 1]) {
            translate([sx * (body_half_w + outer_r), fillet_y])
                circle(r = outer_r);
        }

        // Otwory na szyjki złączek + wlot zatrzasku
        for (sx = [-1, 1]) {
            cx = sx * collet_pitch / 2;
            translate([cx, 0])
                circle(r = collet_r);
            translate([cx - mouth_w / 2, 0])
                square([mouth_w, outer_r + 2.0]);
        }

        // Skrócenie samych końcówek zębów (Y <= 3.55 mm jak w oryginale)
        translate([-20, 3.55])
            square([40, 10]);
    }
}

module dual_bowden_clip_clean() {
    union() {
        // 1. Pełna, lita płytka 1.60 mm (bez osłabiającego napisu!) z klinem naprowadzającym z przodu
        intersection() {
            linear_extrude(height = base_t)
                clip_base_2d();
            // Delikatna faza klinowa na samych końcówkach zębów (ułatwia wsuwanie pod kołnierz)
            rotate([90, 0, 90])
                linear_extrude(height = 30, center = true)
                    polygon(points = [
                        [back_y - 1.0, 0.0],
                        [3.6,          0.0],
                        [3.6,          1.10],
                        [1.8,          base_t],
                        [back_y - 1.0, base_t]
                    ]);
        }

        // 2. Tylny uchwyt palcowy (Z = 0 .. 5.60 mm, grubość 2.0 mm)
        translate([-body_half_w, back_y, 0])
            cube([2 * body_half_w, grip_t, grip_h]);

        // 3. Mała faza 45 st. (0.8 mm) u podstawy uchwytu palcowego (dodatkowe wzmocnienie)
        translate([0, back_y + grip_t, base_t])
            rotate([90, 0, 90])
                linear_extrude(height = 2 * body_half_w, center = true)
                    polygon(points = [
                        [-0.01, -0.01],
                        [ 0.80, -0.01],
                        [-0.01,  0.80]
                    ]);
    }
}

for (i = [0 : count - 1]) {
    translate([(i - (count - 1) / 2) * 24.0, 0, 0])
        dual_bowden_clip_clean();
}
