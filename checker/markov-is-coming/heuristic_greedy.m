function [path] = heuristic_greedy (start_position, probabilities, Adj)
	% start_position -> the starting point in the labyrinth
	% probabilities -> vector of associated probabilities: including WIN and LOSE
	% Adj -> adjacency matrix

	% path -> the states chosen by the algorithm

	path = [];
	nrStates = size(probabilities);
	nrStates = nrStates(1);
	path = [path, start_position];
	visited = zeros(nrStates, 1);
	visited(start_position) = true;
	while (~isempty(path));
		position = path(end);
		if(position == nrStates-1)
			return;
		end
		neighBest = -1;
		probMax = 0;
		neighbours = find(Adj(position, :));
		[~, l] = size(neighbours);
		for i = 1:l
			neigh = neighbours(i);
			if (~visited(neigh) && probabilities(neigh)>probMax)
				probMax = probabilities(neigh);
				neighBest = neigh;
			end
		end
		if neighBest == -1
			path(end) = [];
		else 
			visited(neighBest) = true;
			path = [path, neighBest];
		end
	end
end
