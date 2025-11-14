function y_interp = P_spline (coef, x, x_interp)
	% si(x)   = ai + bi(x - xi) + ci(x - xi)^2 + di(x - xi)^3, i = 0 : n - 1
	% coef = [a0, b0, c0, d0, a1, b1, c1, d1, ..., an-1, bn-1, cn-1, dn-1]
	% x = [x0, x1, ..., xn]
	% y_interp(i) = P_spline(x_interp(i)), i = 0 : length(x_interp) - 1
	% Be careful! Indexes in Matlab start from 1, not 0

	% TODO: Calculate y_interp using the Spline coefficients
	nr_val = length(x_interp);
	n = length(x);
	% loop de cate elemente sunt in x_interp
	for k=1:nr_val
		% salvez valoarea
		nr = x_interp(k);
		% calculez si(nr)
		for i=1:n-1
			% caut din ce interval face parte valoarea
			if x(i) <= nr && x(i+1) >= nr
				% iau coeficientii
				a = coef(4*(i-1)+1);
				b = coef(4*(i-1)+2);
				c = coef(4*(i-1)+3);
				d = coef(4*(i-1)+4);
				
				% calculez diferenta dintre valoare si extrema
				% din stanga a intervalului
				dif = nr - x(i);
				
				% calculez si(nr)
				y_interp(k) = a + b*dif + c*dif^2 + d*dif^3;
			end
		end
	end
end