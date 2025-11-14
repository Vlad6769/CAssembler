function [Y, InitialMatrix] = parse_csv_file(file_path)
  % path -> a relative path to the .csv file
  
  % Y -> the vector with all actual values
  % InitialMatrix -> the matrix that must be transformed

  % TODO: parse_csv_file implementation

  % sursa str2double - "https://octave.sourceforge.io/octave/function/str2double.html"

  % sursa feof - "https://octave.sourceforge.io/octave/function/feof.html"

  f = fopen(file_path,"r");
  l=fgetl(f); % citesc prima linie (headear din CSV)
  c=0;
  for i=1:length(l) % numar cate aparitii are ','
    if l(i)==','
      c+=1;
    end
  end
  % c = numarul de coloane
  c+=1;
  new_l=fgetl(f);
  el = strsplit(new_l,','); % scriu linia fara ',', pe coloane
  InitialMatrix = el;
  while ~feof(f) % parcurg fisierul pana la sfarsit
    new_l=fgetl(f);
    el = strsplit(new_l,',');
    InitialMatrix = [InitialMatrix;el];
    % repet pasii si concatenez la matrice linia
  end
  Y = InitialMatrix(:,1); % vectorul Y primeste prima coloana
                          % din matricea obtinuta
  Y = str2double(Y); % transform el din type string
  InitialMatrix(:,1)=[]; % sterg prima coloana
  fclose(f);
end
