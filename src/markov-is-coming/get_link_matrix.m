function [Link] = get_link_matrix (Labyrinth)
	% Labyrinth -> the matrix of all encodings

  % Link -> the link matrix associated to the given labyrinth

  Adj = get_adjacency_matrix(Labyrinth);
  [m, n] = size(Adj);
  Link = zeros(m, n);
  for i = 1:m
    Link(i, :) = Adj(i, :) ./ sum(Adj(i, :));
  end
end
