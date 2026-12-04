size(15cm);
usepackage("amsmath");
defaultpen(fontsize(11pt));
pair O = (0, 0);

pair v1 = (4, 1);
pair v2 = (1.6, 2);
pair w = (-2, 3.3);

// Left: two blue parallelograms with bottom triangle highlighted in orange
picture leftpic, rightpic;

// Common region: polygon O -> (v1+v2) -> (v1+v2+w) -> (v1+w) -> w -> O
path common_poly = O--(v1+v2)--(v1+v2+w)--(v1+w)--w--cycle;
path tri_bot = O--v1--(v1+v2)--cycle;
path tri_top = shift(w)*tri_bot;

// Left picture: blue parallelograms = common_poly + tri_bot
fill(leftpic, O--v1--(v1+w)--w--cycle, palecyan);
fill(leftpic, shift(v1)*(O--v2--(v2+w)--w--cycle), paleblue);
fill(leftpic, tri_bot, rgb(1.0, 0.78, 0.45));
draw(leftpic, tri_bot, orange + linewidth(1.2));
draw(leftpic, tri_top, orange + dashed + linewidth(1.0));
draw(leftpic, O--w, black, EndArrow, Margins);
draw(leftpic, v1--(v1+w), black + dashed);
draw(leftpic, (v1+v2)--(v1+v2+w), black, EndArrow, Margins);
draw(leftpic, O--v1, blue, EndArrow, Margins);
draw(leftpic, v1--(v1+v2), blue, EndArrow, Margins);
draw(leftpic, w--(v1+w), blue);
draw(leftpic, (v1+w)--(v1+v2+w), blue);
draw(leftpic, O--(v1+v2), deepgreen + linewidth(1.0));
// Curved/straight slide arrow showing +w translation of the triangle
pair c_bot = (O + v1 + (v1+v2))/3;
pair c_top = c_bot + w;
draw(leftpic, "$+\mathbf{w}$", c_bot--c_top, dir(200), red + linewidth(1.3), EndArrow(6), Margins);

dot(leftpic, "$\mathbf{0}$", O, dir(225));
dot(leftpic, "$\mathbf{v}_1$", v1, dir(270));
dot(leftpic, "$\mathbf{v}_1+\mathbf{v}_2$", v1+v2, dir(315));
dot(leftpic, "$\mathbf{w}$", w, dir(180));
dot(leftpic, v1+w);
dot(leftpic, v1+v2+w);
label(leftpic, "Cut the orange triangle\ldots", (2.2, -1.6));

// Right picture: green parallelogram = common_poly + tri_top
fill(rightpic, O--(v1+v2)--(v1+v2+w)--w--cycle, palegreen);
fill(rightpic, tri_top, rgb(1.0, 0.78, 0.45));
draw(rightpic, tri_top, orange + linewidth(1.2));
draw(rightpic, tri_bot, orange + dashed + linewidth(1.0));
draw(rightpic, O--w, black, EndArrow, Margins);
draw(rightpic, (v1+v2)--(v1+v2+w), black, EndArrow, Margins);
draw(rightpic, O--(v1+v2), deepgreen + linewidth(1.1), EndArrow, Margins);
draw(rightpic, w--(v1+v2+w), deepgreen + linewidth(1.1), EndArrow, Margins);

dot(rightpic, "$\mathbf{0}$", O, dir(225));
dot(rightpic, "$\mathbf{v}_1$", v1, dir(270));
dot(rightpic, "$\mathbf{v}_1+\mathbf{v}_2$", v1+v2, dir(315));
dot(rightpic, "$\mathbf{w}$", w, dir(180));
dot(rightpic, v1+w);
dot(rightpic, v1+v2+w);
label(rightpic, "\ldots and slide it up by $+\mathbf{w}$!", (2.2, -1.6));

add(leftpic);
add(shift(11.5, 0)*rightpic);
