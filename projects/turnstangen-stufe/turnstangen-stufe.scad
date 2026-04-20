// --- Parameter ---
loch_abstand = 90;      // Abstand der Lochmitten
loch_durchmesser = 12.5; // Etwas Spiel für 12mm Bolzen
mutter_aussparung = 30;
balken_breite = 40;      // Breite des Balkens
stufen_tiefe = 40;      // Wie weit die Stufe herausragt
stufen_hoehe = 150;
platten_breite = 70;     // Breite der Montageplatte
platten_dicke = 10;
loch_oben_y = -(loch_abstand/2)+30;
loch_unten_y = loch_oben_y + loch_abstand;

$fn = 500;

union() {
    // Montageplatte
    difference() {
        translate([0, 15, 5])
            cube([platten_breite, 170, 10], center=true);
        
        // Die zwei Befestigungslöcher
        translate([0, loch_unten_y, 0])
            cylinder(h=30, d=loch_durchmesser, center=true);
        translate([0, loch_oben_y, 0])
            cylinder(h=30, d=loch_durchmesser, center=true);
    }
    difference() {
    // Verstärkungswinkel (Gusset)
        intersection() {
            translate([-platten_breite/2, -70, platten_dicke])
                rotate([90, 0, 90])
                    linear_extrude(height = platten_breite)
                        polygon(points=[[0,0], [stufen_hoehe,0], [0, stufen_tiefe]]);
            translate([0,0,platten_dicke])
                rotate([90, 0, 0])
                    cylinder(h=240,d=platten_breite, center=true);
        }
        translate([0,55 , platten_dicke])
            cube([mutter_aussparung, 140,90], center=true);
        translate([0, loch_oben_y, 0])
            cylinder(h=90, d=mutter_aussparung, center=true);
    }
}