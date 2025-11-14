function [Theta] = normal_equation(FeatureMatrix, Y, tol, iter)
  % FeatureMatrix -> the matrix with all training examples
  % Y -> the vector with all actual values
  % tol -> the learning rate
  % iter -> the number of iterations
  % tol -> the tolerance level for convergence of the conjugate gradient method

  % Theta -> the vector of weights
  
  % TODO: normal_equation implementation

  % trebuie rez ecuatia A*Theta = b
  % am implementat algoritmul: Conjugate Gradient Method din documentul temei

  [m, n] = size(FeatureMatrix);
  Theta0 = zeros(n,1);
  A = FeatureMatrix' * FeatureMatrix;
  b = FeatureMatrix' * Y;
  Theta=Theta0;
  r0 = b-A*Theta0;
  v = r0;
  tol_squared = tol*tol;
  k=1;
  while k<= iter && (r0' * r0) > tol_squared
    t = (r0'*r0)/(v'*A*v);
    Theta = Theta0 + t*v;
    r = r0 - t*A*v;
    s = (r' * r)/(r0' * r0);
    v2=r+s*v;
    k+=1;
    % updatam vechile valori si reptam procesul pana iese din while
    r0 = r;
    Theta0=Theta;
    v = v2;
  end
  Theta=[0;Theta];
  % adaugam la vectorul de solutie un 0 (Theta0)
end
