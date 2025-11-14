function [X_train, y_train, X_test, y_test] = split_dataset(X, y, percent)
  % X -> the loaded dataset with all training examples
  % y -> the corresponding labels
  % percent -> fraction of training examples to be put in training dataset
  
  % X_[train|test] -> the datasets for training and test respectively
  % y_[train|test] -> the corresponding labels
  
  % Example: [X, y] has 1000 training examples with labels and percent = 0.85
  %           -> X_train will have 850 examples
  %           -> X_test will have the other 150 examples

  % TODO: split_dataset implementation

  % sursa randperm - "https://octave.sourceforge.io/octave/function/randperm.html"

  [m, n] = size(X);
  l=randperm(m); % realizeaza un vector permutat cu el de la 1:m
  X = X(l,:);
  y = y(l,:);
  % rearanjam matricele cu ordinea noua
  l_train = ceil(percent*m); % cate linii va avea matricea train, restu test

  X_train = zeros(l_train,n);
  y_train = zeros(l_train,1);
  X_test = zeros(m-l_train,n);
  y_test = zeros(m-l_train,1);

  for i=1:l_train
    X_train(i,:) = X(i,:); % atribuirea liniilor
    y_train(i) = y(i,1);
  end
  for i=l_train+1:m
    X_test(i-l_train,:) = X(i,:);
    y_test(i-l_train) = y(i,1);
  end
end
