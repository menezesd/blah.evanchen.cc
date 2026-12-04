size(7.5cm);
usepackage("amsmath");
defaultpen(fontsize(11pt));

// Clean 2D oblique projection of a 3D parallelepiped spanned by v1, v2, v3
pair O = (0, 0);
pair v1 = (4.0, 0.5);
pair v2 = (1.8, 2.0);
pair v3 = (0.7, 3.6);

pair v12 = v1 + v2;
pair v13 = v1 + v3;
pair v23 = v2 + v3;
pair v123 = v1 + v2 + v3;

// Back faces (lightly shaded)
fill(O--v1--v12--v2--cycle, palecyan + opacity(0.35));
fill(O--v2--v23--v3--cycle, paleblue + opacity(0.35));

// Visible front/top/right faces
fill(O--v1--v13--v3--cycle, palecyan + opacity(0.45));
fill(v1--v12--v123--v13--cycle, paleblue + opacity(0.5));
fill(v3--v13--v123--v23--cycle, palegreen + opacity(0.45));

// Hidden edges (dashed)
draw(v2--v12, gray(0.35) + dashed);
draw(v2--v23, gray(0.35) + dashed);
draw(O--v2, blue + dashed, EndArrow(5), Margins);

// Visible edges
draw(v1--v12--v123--v23--v3--v13--v1, black + linewidth(0.8));
draw(v13--v123, black + linewidth(0.8));

// Spanning vectors
draw(O--v1, red + linewidth(1.3), EndArrow(6), Margins);
draw(O--v3, deepgreen + linewidth(1.3), EndArrow(6), Margins);

dot("$\mathbf{0}$", O, dir(225));
dot("$\mathbf{v}_1$", v1, dir(-35), red);
dot("$\mathbf{v}_2$", v2, dir(135), blue);
dot("$\mathbf{v}_3$", v3, dir(135), deepgreen);
dot(v12);
dot(v13);
dot(v23);
dot("$\mathbf{v}_1+\mathbf{v}_2+\mathbf{v}_3$", v123, dir(45));
