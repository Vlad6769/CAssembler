function [decoded_path] = decode_path (path, lines, cols)
	% path -> vector containing the order of the states that arrived
	% 		 to a winning position
	% lines -> numeber of lines
	% cols -> number of columns
	
	% decoded_path -> vector of pairs (line_index, column_index)
  %                 corresponding to path states
  % hint: decoded_path does not contain indices for the WIN state

  % TODO: decode_path implementation
	m = lines;
	n = cols;
	decoded_path = zeros(length(path)-1,2); % init matricea de decodare
	c=0;
	for i=1:length(path)-1 % parcurg path-u pana la win (fara el)
		l=1;
		cnt=0;
		while l*n<path(i) % caut pe ce linie din matrice se afla path(i)
			l+=1;
		end
		for k=l*n-n+1:l*n % parcurg coloanele de la 1 la n cautand path(i)
			cnt+=1;
			if k==path(i) % cand il gasesc salvez coloana
				c = cnt;
				break;
			end
		end
		decoded_path(i,1) = l; % scriem matricea decodata pe 2 coloane
		decoded_path(i,2) = c;
	end
end
