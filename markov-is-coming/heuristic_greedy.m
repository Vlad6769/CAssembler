function [path] = heuristic_greedy (start_position, probabilities, Adj)
	% start_position -> the starting point in the labyrinth
	% probabilities -> vector of associated probabilities: including WIN and LOSE
	% Adj -> adjacency matrix
	
	% path -> the states chosen by the algorithm
  
  % TODO: heuristic_greedy implementation

  % e garantat ca exista un drum spre WIN

  % sursa isempty - "https://octave.sourceforge.io/communications/function/isempty.html"

  % sursa all - "https://octave.sourceforge.io/octave/function/all.html"

	path=[start_position]; % init vec cale cu poz de inceput
	m = length(Adj); % pozitii matrice
	neig = zeros(m,1); % vector de vecini de lungime m
	visited = zeros(m,1); % vectorul de poz vizitate
	visited(start_position) = 1; % marcam poz de inceput ca si vizitata
	while ~isempty(path)
		best = -1;
		position = path(end); % iau poz curenta ca fiin ult el din path
		if(position == m-1)
			return; % daca sunt in state-ul de WIN
		end
		for i=1:m
			% caut toti vecinii nevizitati
			neig(i)=(Adj(position,i) == 1) && (visited(i)==0);
		end
		if all(neig==0)
		% daca sunt intr-o poz care nu mai are vecini valabili, ma intorc
			path(end)=[];
			continue;
		end
		% caut vecinul cu cea mai mare sansa de castig cu ajutorul vectorului de 
		% probabilitate
		for i=1:m
			if (neig(i)~=0)
				if(probabilities(i)>best)
					best = probabilities(i);
					poz_best = i; % poz vecinului cel mai bun
				end
			end
		end
		visited(poz_best) = 1; % marchez poz ca vizitata
		path=[path,poz_best]; % adaug la path poz
	end
end
