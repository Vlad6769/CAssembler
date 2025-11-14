function [FeatureMatrix] = prepare_for_regression(InitialMatrix)
  % InitialMatrix -> the matrix that must be transformed

  % FeatureMatrix -> the matrix with all training examples
  
  % TODO: prepare_for_regression implementation

  % sursa isnan - "https://octave.sourceforge.io/octave/function/isnan.html"

  % sursa str2double - "https://octave.sourceforge.io/octave/function/str2double.html"

  [m, n] = size(InitialMatrix);
  FeatureMatrix = zeros(m,n+1); % noua matrice plus o coloana

  for i=1:m
  ok=0;
    for j=1:n
        if strcmp(InitialMatrix{i,j},"semi-furnished")
          ok=1;
          FeatureMatrix(i,j) = 1;
          FeatureMatrix(i,j+1) = 0;
        elseif strcmp(InitialMatrix{i,j},"furnished")
          ok=1;
          FeatureMatrix(i,j) = 0;
          FeatureMatrix(i,j+1) = 0;
        elseif strcmp(InitialMatrix{i,j},"unfurnished")
          ok=1;
          FeatureMatrix(i,j) = 0;
          FeatureMatrix(i,j+1) = 1;
        elseif strcmp(InitialMatrix{i,j},"no")
          FeatureMatrix(i,j) = 0;
        elseif strcmp(InitialMatrix{i,j},"yes")
          FeatureMatrix(i,j) = 1;
        elseif ok==1 % daca am trecut de coloana cu "furnished"
            if isnan(str2double(InitialMatrix{i,j}))==0
            % verifica daca elem e de fapt numar si-l converteste
            FeatureMatrix(i,j+1) = str2double(InitialMatrix{i,j});
            else
            FeatureMatrix(i,j+1) = InitialMatrix{i,j};
            end
        elseif isnan(str2double(InitialMatrix{i,j}))==0 % daca nu am trecut de
                                                        % coloana respectiva
                                                        % verific acelasi lucru
            FeatureMatrix(i,j) = str2double(InitialMatrix{i,j});
        else
            FeatureMatrix(i,j) = InitialMatrix{i,j};
        end
    end
  end
end
