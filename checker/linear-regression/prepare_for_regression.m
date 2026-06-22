function [FeatureMatrix] = prepare_for_regression(InitialMatrix)
  % InitialMatrix -> the matrix that must be transformed

  % FeatureMatrix -> the matrix with all training examples
  
  [m, n] = size(InitialMatrix);
  FeatureMatrix = zeros(m, n);
  col = 1; %corresponding column of FeatureMatrix
  for j = 1:n
    col_inc = 1;
    for i = 1:m
      if strcmp(InitialMatrix{i, j}, 'yes')
        FeatureMatrix(i, col) = 1;
      elseif strcmp(InitialMatrix{i, j}, 'no')
        FeatureMatrix(i, col) = 0;
      elseif strcmp(InitialMatrix{i, j}, 'furnished')
        FeatureMatrix(i, col) = 0;
        FeatureMatrix(i, col+1) = 0;
        col_inc = 2;
      elseif strcmp(InitialMatrix{i, j}, 'unfurnished')
        FeatureMatrix(i, col) = 0;
        FeatureMatrix(i, col+1) = 1;
        col_inc = 2;
      elseif strcmp(InitialMatrix{i, j}, 'semi-furnished')
        FeatureMatrix(i, col) = 1;
        FeatureMatrix(i, col+1) = 0;
        col_inc = 2;
      else
        FeatureMatrix(i, col) = str2num(InitialMatrix{i, j});
      end
    end
    col=col+col_inc;
  end
end
