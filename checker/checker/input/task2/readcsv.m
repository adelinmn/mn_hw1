function [Y, InitialMatrix] = readcsv(file_path)
    % path -> a relative path to the .csv file
    
    % Y -> the vector with all actual values
    % InitialMatrix -> the matrix that must be transformed
  
    f = fopen('Housing.csv', "r");
  
    header =fgetl(f);
    cols = length(strsplit(header, ','));
    data = textscan(f, '%s', 'Delimiter', ',');
    data = data{1};
    lines = length(data)/cols;
    Y = zeros(lines, 1);
    InitialMatrix = cell(lines, cols-1);
    for i = 1:lines
      Y(i) = str2num(data{(i-1)*cols+1});
      for j = 1:cols-1
        InitialMatrix{i, j} = data{(i-1)*cols+j+1};
      end
    end
    fclose(f);
  end
  