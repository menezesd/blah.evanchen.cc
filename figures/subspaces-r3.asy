size(14cm);
usepackage("amsmath");
usepackage("amssymb");
defaultpen(fontsize(10pt));

// Helper to draw a small 3D axes frame in oblique projection
pair proj(real x, real y, real z) {
  return (x - 0.45*y, z - 0.35*y);
}

void draw_axes(picture pic) {
  pen ax = gray(0.55) + linewidth(0.6);
  draw(pic, proj(-1.4,0,0)--proj(1.5,0,0), ax, EndArrow(4));
  draw(pic, proj(0,-1.4,0)--proj(0,1.5,0), ax, EndArrow(4));
  draw(pic, proj(0,0,-1.3)--proj(0,0,1.5), ax, EndArrow(4));
}

// Panel 1: dim 0 (origin)
picture p0;
draw_axes(p0);
dot(p0, "$\mathbf{0}$", proj(0,0,0), dir(25), red + linewidth(4));
label(p0, "$\dim W = 0$ (origin)", (0, -2.0));

// Panel 2: dim 1 (line through origin)
picture p1;
draw_axes(p1);
draw(p1, proj(-1.2,-0.8,-0.9)--proj(1.2,0.8,0.9), blue + linewidth(1.4), Arrows(4));
dot(p1, proj(0,0,0), red + linewidth(3));
label(p1, "$\dim W = 1$ (line)", (0, -2.0));

// Panel 3: dim 2 (plane through origin)
picture p2;
draw_axes(p2);
path pl = proj(-1.1,-1.1,-0.35)--proj(1.1,-1.1,0.45)--proj(1.1,1.1,0.35)--proj(-1.1,1.1,-0.45)--cycle;
fill(p2, pl, palecyan + opacity(0.65));
draw(p2, pl, deepblue + linewidth(0.8));
dot(p2, proj(0,0,0), red + linewidth(3));
label(p2, "$\dim W = 2$ (plane)", (0, -2.0));

// Panel 4: dim 3 (all of R^3)
picture p3;
pair c000 = proj(-0.9,-0.9,-0.9), c100 = proj(0.9,-0.9,-0.9),
     c110 = proj(0.9,0.9,-0.9),  c010 = proj(-0.9,0.9,-0.9),
     c001 = proj(-0.9,-0.9,0.9), c101 = proj(0.9,-0.9,0.9),
     c111 = proj(0.9,0.9,0.9),   c011 = proj(-0.9,0.9,0.9);
fill(p3, c000--c100--c101--c001--cycle, palegreen + opacity(0.35));
fill(p3, c100--c110--c111--c101--cycle, palegreen + opacity(0.45));
fill(p3, c001--c101--c111--c011--cycle, palegreen + opacity(0.55));
draw(p3, c000--c010--c110, deepgreen + dashed);
draw(p3, c010--c011, deepgreen + dashed);
draw(p3, c000--c100--c101--c001--cycle, deepgreen);
draw(p3, c100--c110--c111--c101, deepgreen);
draw(p3, c001--c011--c111, deepgreen);
draw_axes(p3);
dot(p3, proj(0,0,0), red + linewidth(3));
label(p3, "$\dim W = 3$ (all of $\mathbb{R}^3$)", (0, -2.0));

add(p0);
add(shift(4.6, 0)*p1);
add(shift(9.2, 0)*p2);
add(shift(13.8, 0)*p3);
