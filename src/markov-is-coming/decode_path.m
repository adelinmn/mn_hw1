function [decoded_path] = decode_path (path, lines, cols)
	% path -> vector containing the order of the states that arrived
	% 		 to a winning position
	% lines -> numeber of lines
	% cols -> number of columns
	
	% decoded_path -> vector of pairs (line_index, column_index)
  %                 corresponding to path states
	[~, len] = size(path);
	decoded_path = zeros(len-1, 2);
	for i = 1:len-1
		l = ceil(path(i)/cols);
		c = mod(path(i), cols);
		if c == 0
			c = cols;
		end
		decoded_path(i, :) = [l, c];
	end
end
