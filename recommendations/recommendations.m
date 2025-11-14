function recoms = recommendations(path, liked_theme, num_recoms, min_reviews, num_features)
  # TODO: Get the best `num_recoms` recommandations similar with 'liked_theme'.
  % obtin matricea
  mat = read_mat(path);
  % preprocesam matricea
  mat = preprocess(mat,min_reviews);
  % aplicam reduced SVD
  [U, S, V] = svds(mat,num_features);
  % preiau dimensiunile
  [m, n] = size(V);
  vector = zeros(m,1);
  recoms = zeros(num_recoms,1);
  vector_sim = zeros(m,1);
  vec_normat = zeros(m, 1);
  normati = zeros(m,1);

  % pastram vectorul coloana cu tema apreciata
  liked_vector = V(liked_theme,:)';
  % formam vectorul coloana din inmultirea fiecarei linii a lui V cu liked_vec
  vector = V * liked_vector;
  % normam liniile lui V
  vec_normat = sqrt(sum(V.^2,2));
  % normam liked_vector
  liked_norm = norm(liked_vector);
  % inmultim cei doi vectori normati element cu element
  normati = vec_normat .* liked_norm;
  % calculez vectorul de similaritati
  vector_sim = vector ./ normati;
  
  % sortez descrescator vectorul de similaritati si salvez indicii in "indice"
  [vector_sim,indice] = sort(vector_sim,'descend');
  % sar peste primul indice (e pentru tema liked)
  recoms = indice(2:num_recoms+1);
  recoms = recoms';
end