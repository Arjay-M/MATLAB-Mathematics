 %Project 1, Polynomail
 %ask the user for the x-intercepts of the two different trinomail funtions
tri1 = input("Please enter the two zeroes of a trinomial function, f(x), in the form [x1 x2]:");
tri2 = input("Enter the two zeroes of a second trinomial function, g(x), in the form [x1 x2]:");

%%finding roots
fx = poly(tri1);
gx = poly(tri2);

%%muliplting polynomials
triProduct = conv(tri1,tri2);

%%adding polynomails
triSum = fx + gx;

%%substracing polynomials
triSub = fx - gx;

%%dividing polynomials
[answer, remainder] = deconv(fx,gx);

%output results
fprintf("f(x) = %gx^2 + %gx + %g\n",fx);

fprintf("g(x) = %gx^2 + %gx + %g\n",gx);

fprintf("f(x) + g(x) = %gx^2 + %gx + %g\n",triSum);

fprintf("f(x) - g(x) = %gx^2 + %gx + %g\n",triSub);

fprintf("f(x) * g(x) = %gx^2 + %gx + %g \n ",triProduct);

fprintf("f(x) / g(x) = ");
fprintf("%g ", answer);
fprintf("remainder %g\n",remainder(3));


plot (fx, "-")
hold on
plot(gx,"-")
hold on
plot(triSum,"-")
hold on
plot(triSub,"-")
hold on
plot (triProduct,"-")

title("polynomails")
funtions = ["f(x)","g(x)","f(x)+g(x)","f(x)-g(x)","f(x)*g(x)"];
legend(funtions,'Location','northwest');
grid
