function [Y, InitialMatrix] = parse_data_set_file(file_path)
  f = fopen(file_path, "r");

  m = fscanf(f, "%d", 1);
  n = fscanf(f, "%d", 1);

  Y = zeros(m, 1);
  InitialMatrix = cell(m, n);

  for i = 1 : m
    data = fscanf(f, "%d", 1);
    Y(i) = data;
    for j = 1 : n
      data = fscanf(f, "%s", 1);
      InitialMatrix{i, j} = data;
    end
  end

  fclose(f);
end