function [Adj] = get_adjacency_matrix (Labyrinth)
  [n, m] = size(Labyrinth);
  Adj = sparse(n*m+2, n*m+2);

  d = [-1, 1, m, -m]; %vest, est, sud, nord

  winnod = n*m+1;
  losenod = n*m+2;

  Adj(winnod, winnod) = 1;
  Adj(losenod, losenod) = 1;

%for border cells
  for j = 1:m
    if ~bitget(Labyrinth(1, j), 4)
      Adj(j, winnod) = 1;
    end
    if ~bitget(Labyrinth(n, j), 3)
      Adj(m*(n-1)+j, winnod) = 1;
    end
  end
  for i = 1: n
    if ~bitget(Labyrinth(i, 1), 1)
      Adj(m*(i-1)+1, losenod) = 1;
    end
    if ~bitget(Labyrinth(i, m), 2)
      Adj(m*i, losenod) = 1;
    end
  end


  for i = 1:n
    for j = 1:m
      nod = (i-1)*m+j;
      for k = 1:4
        if (i == 1 && k == 4) || (i == n && k == 3) || (j == 1 && k == 1) || (j == m && k == 2)
          continue
        end
        if bitget(Labyrinth(i, j), k) == 0
          Adj(nod+d(k), nod) = 1;
          Adj(nod, nod+d(k)) = 1;
        end
       end
    end
  end
  % disp(Adj);
end
