function [Error] = ridge_regression_cost_function(Theta, Y, FeatureMatrix, lambda)
  % Theta -> the vector of weights
  % Y -> the vector with all actual values
  % FeatureMatrix -> the matrix with all training examples
  % lambda -> regularization parameter that controls the amount of 
  %           shrinkage applied to the regression coefficients

  % Error -> the error of the regularized cost function

  % TODO: ridge_regression_cost_function implementation

  [m, n] = size(FeatureMatrix);
  val_prezisa = 0;
  suma = 0;
  suma_theta=0;
  Error=0;
  for i=1:m
    val_prezisa=0;
    for k=1:n
      % calculez valoarea prezisa pentru predictori (elem matricei)
      val_prezisa+=Theta(k+1) * FeatureMatrix(i,k);
    end
    % calculam suma de la 1:m din (val prezisa - iesirile pentru antrenamentul
    % respectiv)
    suma += (val_prezisa - Y(i)) .^2;
  end
    for k=1:n
      suma_theta += Theta(k).^2; % calculez suma coef la patrat pentru a calcula
                                 % termenul specific regularizarii L2
    end
  Error = suma/(2*m)+lambda*suma_theta;
  % functia regularizarii de cost JL2
end
