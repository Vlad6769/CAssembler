function mat = read_mat(path)
  # TODO: Parse the .csv file and return the matrix of values (without row and column headers).
  % citesc datele din csv fara header
  mat = csvread(path,1,0);
  [m,n] = size(mat);
  % elimin si prima coloana
  mat = mat(:,2:n);
end