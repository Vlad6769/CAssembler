function reduced_mat = preprocess(mat, min_reviews)
  # TODO: Remove all user rows from `mat` that have strictly less then `min_reviews` reviews.
  [m,n] = size(mat);
  i = 1;
  k = 1;
  % parcurg toata matricea
  for i=1:m
    cnt = 0;
    % numar cate elemente diferite de 0 se afla pe linia i
    % https://octave.sourceforge.io/octave/function/nnz.html - sursa
    cnt = nnz(mat(i,1:n)); % numarul de elemente dif de 0 (am gasit functia pe net)
    % daca contorul e mai mare decat minimul de review-uri necesar
    % pastrez indexu liniei intr un vector
    if cnt >= min_reviews
      linie(k) = i;
      k++;
    end
  end
  % salvez matricea
  reduced_mat = mat(linie(1:k-1),:);
end