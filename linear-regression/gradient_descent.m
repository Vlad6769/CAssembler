function [Theta] = gradient_descent(FeatureMatrix, Y, n, m, alpha, iter)
  % FeatureMatrix -> the matrix with all training examples
  % Y -> the vector with all actual values
  % n -> the number of predictors
  % m -> the number of trainings
  % alpha -> the learning rate
  % iter -> the number of iterations

  % Theta -> the vector of weights

  % TODO: gradient_descent implementation
  suma2 = 0;
  delta_J = 0;
  Theta = zeros(n+1,1);

  for pas=1:iter
    val_prezisa = Theta(2:end)' * FeatureMatrix' + Theta(1);
    % calculam valoarea prezisa pentru predictori (elem matricei)
    for t=1:n
    suma2=0;
      for i=1:m
      % calculam suma de la 1:m din (val prezisa - iesirile pentru antrenamentul
      % respectiv) * intrarea de antrenament
      suma2 += (val_prezisa(i) - Y(i)) * FeatureMatrix(i,t);
      end
      delta_J = suma2/m;
      Theta(t+1) = Theta(t+1) - alpha * delta_J;
      % realizam calculele de iter ori
    end
  end
end
