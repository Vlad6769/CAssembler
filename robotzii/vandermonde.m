function coef = vandermonde(x, y)
    % x = [x0, x1, ..., xn]'
    % y = [y0, y1, ..., yn]'
    % coef = [a0, a1, a2, ..., an]'

    % TODO: Calculate the Vandermonde coefficients
    n = length(x);
    A = zeros(n,n);
    b = zeros(n,1);

    % calculez matricea A si b
    % prima coloana e 1 restu sunt xi ^ 1: nr de coloane
    for i=1:n
        A(i,1:n) = x(i) .^ (0:n-1);
        b(i) = y(i);
    end
    % rezolv sistemul
    coef = A \ b;
endfunction