function [Y, InitialMatrix] = parse_data_set_file(file_path)
  % path -> a relative path to the .txt file

  % Y -> the vector with all actual values
  % InitialMatrix -> the matrix that must be transformed
  
  % TODO: parse_data_set_file implementation

  % sursa isnan - "https://octave.sourceforge.io/octave/function/isnan.html"

  % sursa str2double - "https://octave.sourceforge.io/octave/function/str2double.html"

  f = fopen(file_path,"r");

  m = fscanf(f,"%d", 1); % nr linii
  n = fscanf(f,"%d", 1); % nr col

  Y = zeros(m,1);
  InitialMatrix = cell(m,n); % facem matricea de tip cell pentru stringuri

  for i=1:m
    Y(i)=fscanf(f,"%d",1); % primu el de pe linie e el pentru Y
    for j=1:n
      InitialMatrix{i,j} = fscanf(f,"%s",1); % citesc tot ca si string-uri
    end
  end

  for i=1:m
    for j=1:n
      if isnan(InitialMatrix{i,j}) % verific daca e numar scris ca string
        InitialMatrix{i,j} = str2double(InitialMatrix{i,j});
        % le transform in numere
      end
    end
  end
end
