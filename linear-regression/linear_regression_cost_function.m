function [Error] = linear_regression_cost_function(Theta, Y, FeatureMatrix)
  % Theta -> the vector of weights
  % Y -> the vector with all actual values
  % FeatureMatrix -> the matrix with all training examples

  % Error -> the error of the regularized cost function

  % TODO: linear_regression_cost_function implementation
  [m, n] = size(FeatureMatrix);
  suma2 = 0;
  Error = 0;
  for i=1:m
  val_prezisa=0;
    for k=1:n
      % calculez valoarea prezisa pentru predictori (elem matricei)
      val_prezisa+=Theta(k+1) * FeatureMatrix(i,k);
    end
    % optional adaug Theta(1) (mereu 0)
  val_prezisa += Theta(1);
  suma2 += (val_prezisa - Y(i))*(val_prezisa - Y(i));
  % calculam suma de la 1:m din (val prezisa - iesirile pentru antrenamentul
  % respectiv)
  end
  Error = suma2/(2*m);
  % calculez suma de cost
end
