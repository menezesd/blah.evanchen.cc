unitsize(0.7cm);
usepackage("amsmath");
defaultpen(fontsize(11pt));
pair origin = (0,0);

real d = 3;

filldraw(box( (-3*d/2,3.5), (-d/2,-4.5) ), opacity(0.1)+lightcyan, blue);
filldraw(box( (d/2,3.5), (3*d/2,-5.5) ), opacity(0.1)+lightred, red);

label(scale(1.5)*"$V$", (-d,4), blue);
dot("$\mathbf{v}_1$", (-d,3), dir(180), blue);
dot("$\mathbf{v}_2$", (-d,2), dir(180), blue);
label("$\vdots$", (-d,1), blue);
dot("$\mathbf{v}_k$", (-d,0), dir(180), blue);
dot("$\mathbf{v}_{k+1}$", (-d,-1), dir(180), blue);
dot("$\mathbf{v}_{k+2}$", (-d,-2), dir(180), blue);
label("$\vdots$", (-d,-3), blue);
dot("$\mathbf{v}_n$", (-d,-4), dir(180), blue);

label(scale(1.5)*"$W$", (d,4), red);
dot("$\mathbf{w}_1$", (d,3), dir(0), red);
dot("$\mathbf{w}_2$", (d,2), dir(0), red);
label("$\vdots$", (d,1), red);
dot("$\mathbf{w}_k$", (d,0), dir(0), red);
dot("$\mathbf{w}_{k+1}$", (d,-1), dir(0), red);
dot("$\mathbf{w}_{k+2}$", (d,-2), dir(0), red);
dot("$\mathbf{w}_{k+3}$", (d,-3), dir(0), red);
label("$\vdots$", (d,-4), red);
dot("$\mathbf{w}_m$", (d,-5), dir(0), red);

label("$T$", (0,3), dir(90));
draw( (-d,3)--(d,3), EndArrow, Margin(3,3) );
draw( (-d,2)--(d,2), EndArrow, Margin(3,3) );
draw( (-d,0)--(d,0), EndArrow, Margin(3,3) );
draw( (-d,-1)--(0,-1), EndArrow, Margin(3,3) );
draw( (-d,-2)--(0,-2), EndArrow, Margin(3,3) );
draw( (-d,-4)--(0,-4), EndArrow, Margin(3,3) );
label("$\mathbf{0}$", (0,-1));
label("$\mathbf{0}$", (0,-2));
label("$\mathbf{0}$", (0,-4));

draw( (5.5,3)--(6,3)--(6,0)--(5.5,0));
label("$\operatorname{im} T$", (6, 1.5), dir(0));
draw( (-5.5,-1)--(-6,-1)--(-6,-4)--(-5.5,-4) );
label("$\ker T$", (-6, -2.5), dir(180));
