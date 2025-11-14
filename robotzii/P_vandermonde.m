function y_interp = P_vandermonde (coef, x_interp)
	% P_vandermonde(x) = a0 + a1 * x + a2 * x^2 + ... + an * x^n
	% coef = [a0, a1, a2, ..., an]'
	% y_interp(i) = P_vandermonde(x_interp(i)), i = 0 : length(x_interp) - 1
	
	% TODO: Calcualte y_interp using the Vandermonde coefficients
	nr_elem = length(x_interp);
	n = length(coef);
	y_interp = zeros(nr_elem,1);
	% loop de cate elemente sunt in x_interp
	for k=1:nr_elem
		% salvez valoarea
		nr = x_interp(k);
		% calculez y_interp
		for i=1:n
			y_interp(k) = y_interp(k) + coef(i)*nr^(i-1);
		end
	end
end