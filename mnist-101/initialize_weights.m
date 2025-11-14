function [matrix] = initialize_weights(L_prev, L_next)
  % L_prev -> the number of units in the previous layer
  % L_next -> the number of units in the next layer

  % matrix -> the matrix with random values
  
  % TODO: initialize_weights implementation

  % sursa rand - "https://octave.sourceforge.io/octave/function/rand.html"

  m = L_next;
  n = L_prev+1 %adaugam bias-ul (prima coloana)

  val = sqrt(6)/sqrt(L_prev+L_next); % folosim formula pentru epsion ()
  matrix = zeros(m,n);

  for i=1:m
    for j=1:n
      matrix(i,j) = rand() * 2 * val - val; % punem in matrice valori cuprinse
                                            % in intervalul (-eps,eps) folosind
                                            % formula alaturata
    end
  end
end
