function [x, err, steps] = perform_iterative (G, c, x0, tol, max_steps)
	% G -> iteration matrix
	% c -> iteration vector
	% x0 -> initial solution
	% tol -> accepted tolerance (norm of the difference between two solutions)
	% max_steps -> the maximum number of iterations
	
	% x -> final solution
	% err -> last calculated difference (as an euclidean norm)
	% steps -> actual number of steps performed

   % TODO: perform_iterative implementation
   % - Credite algoritm Jacobi -
   % Carte MN (Valentin Vintila)

	[m, n] = size(G);
	x=x0;
	err=0;
	steps=0;
	for k=1:max_steps
		steps=k; % numar pasii
		for i=1:m
			x(i) = G(i,:)*x0(:)+c(i); % calculez vectorul de probabilitate de
			% castig pentru fiecare celula din labirint dupa k iteratii
		end
		if norm(x-x0)<tol % verific daca eroarea e mai mica decat
		% toleranta si in acest caz ma opresc
			err=norm(x-x0);
			break;
		end
		x0=x;
	end
end
