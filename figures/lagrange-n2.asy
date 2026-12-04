size(9.5cm);
usepackage("amsmath");
defaultpen(fontsize(10pt));
import graph;

real f(real x) { return x*x - 2*x + 2; }

xaxis("$x$", -1.0, 4.2, Ticks(Label(fontsize(9pt)), Step=1, NoZero, begin=false, end=false), EndArrow);
yaxis("$y$", -0.5, 6.2, Ticks(Label(fontsize(9pt)), Step=1, NoZero, begin=false, end=false), EndArrow);

draw(graph(f, -0.7, 3.4, operator..), blue + linewidth(1.3));
label("$P(x) = x^2 - 2x + 2$", (1.55, 5.4), blue);

pair p1 = (0, 2);
pair p2 = (1, 1);
pair p3 = (3, 5);

dot("$(0, 2)$", p1, dir(35), red + linewidth(4));
dot("$(1, 1)$", p2, dir(-75), red + linewidth(4));
dot("$(3, 5)$", p3, dir(0), red + linewidth(4));
