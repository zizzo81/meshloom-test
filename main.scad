// Name keychain: a word on a base that follows its outline, with a ring for the key ring.
// Print the base in one colour and change filament at the height of the letters (or print it all in one).
// A Meshloom Studio example: change the parameters on the right, or the code below.
// Author: Meshloom
// URL: https://meshloom.studio
// License: CC0 1.0 (public domain): use it as you like

/* [Text] */
// The words
name = "Meshloom";

// @mode: dialog
// @preview: name
// Font
font = "Liberation Sans:style=Bold"; // font

// @scale: mm
// Height of the letters
size = 12; // [6:1:30]

/* [Base] */
// @scale: mm
// How far the base goes beyond the letters
border = 3; // [1:0.5:8]

// @scale: mm
// Thickness of the base
base = 3; // [1.6:0.2:6]

// @scale: mm
// Height of the letters above the base
relief = 1.2; // [0.4:0.2:3]

// @scale: mm
// Diameter of the hole for the key ring
hole = 4.5; // [3:0.5:8]

/* [Colours] */
// Colour of the base
base_colour = "#1c7ed6"; // color

// Colour of the letters
text_colour = "#ffffff"; // color

/* [Hidden] */
$fn = 48;

module word() {
  text(name, size = size, font = font, halign = "left", valign = "center");
}

// the base: the letters grown by the border, plus the ring on the left
module base_shape() {
  offset(r = border) offset(delta = 0.6) word();   // the small delta joins the letters that do not touch
  translate([-hole / 2 - border * 0.6, 0]) circle(d = hole + 2 * border);
}

color(base_colour) linear_extrude(base) difference() {
  base_shape();
  translate([-hole / 2 - border * 0.6, 0]) circle(d = hole);
}
color(text_colour) translate([0, 0, base]) linear_extrude(relief) word();
