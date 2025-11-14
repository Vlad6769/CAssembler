function coef = spline_c2 (x, y)
	% Remember that the indexes in Matlab start from 1, not 0

	% si(x)   = ai + bi(x - xi) + ci(x - xi)^2 + di(x - xi)^3
	% si'(x)  =      bi         + 2ci(x - xi)  + 3di(x - xi)^2
	% si''(x) =                   2ci          + 6di(x - xi)
	% initializam variabilele
	n = length(x);
	A = sparse(4*(n-1),4*(n-1));
	b = sparse(4*(n-1),1);
	linie = 1;
	% TOOD 1: si(xi) = yi, i = 1 : n - 1
	% ai = yi
	for i=1:n-1
		A(linie,4*(i-1)+1) = 1;
		b(linie) = y(i);
		linie=linie+1;
	end
	% TODO 2: s_n-1(xn) = yn
	% calculez dif dintre ultimul si penultimul x
	dif = x(n) - x(n-1);
	% pun in matrice dif la puterea 0:3
	A(linie,4*(n-2)+1:4*(n-2)+4) = [1;dif;dif^2;dif^3];
	%A(linie,4*(n-2)+1) = 1;
	%A(linie,4*(n-2)+2) = dif;
	%A(linie,4*(n-2)+3) = dif^2;
	%A(linie,4*(n-2)+4) = dif^3;
	b(linie) = y(n);
	linie = linie + 1;
	% TODO 3: si(x_i+1) = s_i+1(x_i+1), i = 1 : n - 1
	for i=1:n-2
		% completez matricea cu dif dintre x consecutivi la putere 0:3
		dif = x(i+1) - x(i);
		A(linie,4*(i-1)+1:4*(i-1)+4) = [1;dif;dif^2;dif^3];
		%A(linie,4*(i-1)+1) = 1;
		%A(linie,4*(i-1)+2) = dif;
		%A(linie,4*(i-1)+3) = dif^2;
		%A(linie,4*(i-1)+4) = dif^3;
		A(linie,4*i + 1) = -1;
		linie=linie+1;
	end
	% TODO 4: si'(x_i+1) = s_i+1'(x_i+1), i = 1 : n - 1
	for i=1:n-2
		% completez matricea cu dif dintre x consecutivi la putere 0:3 derivata
		dif = x(i+1) - x(i);
		A(linie,4*(i-1)+1:4*(i-1)+4) = [0;1;2*dif;3*dif^2];
		%A(linie,4*(i-1)+1) = 0;
		%A(linie,4*(i-1)+2) = 1;
		%A(linie,4*(i-1)+3) = 2*dif;
		%A(linie,4*(i-1)+4) = 3*dif^2;
		A(linie,4*i + 2) = -1;
		linie=linie+1;
	end
	% TODO 5: si''(x_i+1) = s_i+1''(x_i+1), i = 1 : n - 1
	for i=1:n-2
	% completez matricea cu dif dintre x consecutivi la putere 0:3 derivata de 2
	% ori
		dif = x(i+1) - x(i);
		A(linie,4*(i-1)+1:4*(i-1)+4) = [0;0;2;6*dif];
		%A(linie,4*(i-1)+1) = 0;
		%A(linie,4*(i-1)+2) = 0;
		%A(linie,4*(i-1)+3) = 2;
		%A(linie,4*(i-1)+4) = 6*dif;
		A(linie,4*i + 3) = -2;
		linie=linie+1;
	end
	% TODO 6: s1''(x1) = 0
	% coef lui ci
	A(linie,3) = 2;
	linie = linie + 1;
	% TODO 7: s_n-1''(x_n) = 0
	% coef lui di
	dif = x(n) - x(n-1);
	A(linie,4*(n-1)) = 6*dif;
	A(linie,4*(n-1)-1) = 2;
	% Solve the system of equations
	coef = A \ b;
end