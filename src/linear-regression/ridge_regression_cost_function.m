function [Error] = ridge_regression_cost_function(Theta, Y, FeatureMatrix, lambda)
  % Theta -> the vector of weights
  % Y -> the vector with all actual values
  % FeatureMatrix -> the matrix with all training examples
  % lambda -> regularization parameter that controls the amount of 
  %           shrinkage applied to the regression coefficients

  % Error -> the error of the regularized cost function

  % TODO: ridge_regression_cost_function implementation
  [m, n] = size(FeatureMatrix);
  h = FeatureMatrix*Theta(2:end);
  Error = (1/(2*m))*sum((h-Y).^2)+lambda*sum(Theta.^2);
end
