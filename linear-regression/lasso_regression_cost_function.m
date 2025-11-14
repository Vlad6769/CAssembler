function [Error] = lasso_regression_cost_function(Theta, Y, FeatureMatrix, lambda)
  % Theta -> the vector of weights
  % Y -> the vector with all actual values
  % FeatureMatrix -> the matrix with all training examples
  % lambda -> regularization parameter that controls the amount of 
  %           shrinkage applied to the regression coefficients

  % Error -> the error of the regularized cost function

  % TODO: lasso_regression_cost_function implementation

  % Lasso Regression
  [m, n] = size(FeatureMatrix);
  val_prezisa = 0;
  suma = 0;
  norma1_theta=0;
  Error=0;
  for i=1:m
    val_prezisa=0;
    for k=1:n
      % calculez valoarea prezisa pentru predictori (elem matricei)
      val_prezisa+=Theta(k+1) * FeatureMatrix(i,k);
    end
    % calculam suma de la 1:m din (val prezisa - iesirile pentru antrenamentul
    % respectiv)
    suma += (Y(i) - val_prezisa) .^2;
  end
    for k=1:n
      norma1_theta += abs(Theta(k+1)); % norma L1 a coeficientilor
    end
  Error = suma/m+lambda*norma1_theta;
  % functia regularizarii de cost JL1
end
