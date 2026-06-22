function [Theta] = gradient_descent(FeatureMatrix, Y, n, m, alpha, iter)
  % FeatureMatrix -> the matrix with all training examples
  % Y -> the vector with all actual values
  % n -> the number of predictors
  % m -> the number of trainings
  % alpha -> the learning rate
  % iter -> the number of iterations

  % Theta -> the vector of weights
  Theta = zeros(n, 1);
  G = zeros(n, 1);

  for i = 1:iter
    h = FeatureMatrix*Theta;
    for j = 1:n
      G(j) = (1/m)*sum((h-Y).*FeatureMatrix(:, j));
    end
    Theta = Theta-alpha*G;
  end
  Theta = [0; Theta];
end
