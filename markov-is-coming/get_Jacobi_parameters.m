function [G, c] = get_Jacobi_parameters (Link)
	% Link -> the link matrix (edge with probabilities matrix)
	
  % G -> iteration matrix
	% c -> iteration vector
	
  % TODO: get_Jacobi_parameters
  [m, n] = size(Link);
  % scoatem liniile si coloanele WIN si LOSE
  m=m-2;
  n=n-2;

  G = sparse(m, n); 
  c = sparse(m, 1);

  for i=1:m
    for j=1:n
      G(i,j)=Link(i,j); % copiez valorile din Link fara coloana WIN
    end
  end
  for i=1:m
    c(i,1)=Link(i,n+1); % copiez valorile de pe coloana WIN
  end
end
