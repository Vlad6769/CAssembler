function similarity = cosine_similarity(A, B)
  # TODO: Compute the cosine similarity between two column vectors.
  A_normalized = norm(A);
  B_normalized = norm(B);
  % folosesc formula data in enunt
  similarity = (A' * B)/(A_normalized * B_normalized);
end