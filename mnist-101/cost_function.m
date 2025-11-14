function [J, grad] = cost_function(params, X, y, lambda, ...
                   input_layer_size, hidden_layer_size, ...
                   output_layer_size)

  % params -> vector containing the weights from the two matrices
  %           Theta1 and Theta2 in an unrolled form (as a column vector)
  % X -> the feature matrix containing the training examples
  % y -> a vector containing the labels (from 1 to 10) for each
  %      training example
  % lambda -> the regularization constant/parameter
  % [input|hidden|output]_layer_size -> the sizes of the three layers
  
  % J -> the cost function for the current parameters
  % grad -> a column vector with the same length as params
  % These will be used for optimization using fmincg
  
  % TODO: cost_function implementation

  % TODO1: get Theta1 and Theta2 (from params). Hint: reshape
  
  % TODO2: Forward propagation
  
  % TODO3: Compute the error in the output layer and perform backpropagation
  
  % TODO4: Determine the gradients
  
  % TODO5: Final J and grad
%  m1 = input_layer_size+1;
%  n1 = hidden_layer_size;
%  m2 = hidden_layer_size+1;
%  n2 = output_layer_size;
%
% [m, n] = size(X);
%  activ_neuroni1 = zeros(m,n+1);
%
%  Theta1 = reshape(params(1:m1*n1),n1,m1);
%  Theta2 = reshape(params((m1*n1)+1:end),n2,m2);
%
%  for i=1:m
%    activ_neuroni1(i,:) = [1,X(i,:)];
%  end
%
%  z2 = zeros(n1,n+1);
%  z2 = Theta1 * activ_neuroni1';
%  
%  [m, n] = size(z2);
%  activ_neuroni2 = zeros(m+1,n);
%  
%  for i=1:m
%    for j=1:n
%      activ_neuroni2(i+1,j) = sigmoid(z2(i,j)); 
%    end
% end
%  
%  activ_neuroni2(1, :) = 1;
%
%  z3 = zeros(n2,n+1);
%  z3 = Theta2 * activ_neuroni2;
%
%  [m, n] = size(z3);
%  activ_neuroni3 = zeros(m,n);
%  for i=1:m
%    for j=1:n
%      activ_neuroni3(i,j) = sigmoid(z3(i,j)); 
%    end
%  end
end
