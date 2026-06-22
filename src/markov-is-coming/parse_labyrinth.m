function [Labyrinth] = parse_labyrinth(file_path)
	% file_path -> the relative path to a file that needs to
  %              be loaded_graphics_toolkits
  
  % Labyrinth -> the matrix of all encodings for the labyrinth's walls
  
  f = fopen(file_path, 'r');
  dims = fscanf(f, '%d', 2);
  n = dims(1);
  m = dims(2);
  Labyrinth = fscanf(f, '%f', [m, n])';
  
end
