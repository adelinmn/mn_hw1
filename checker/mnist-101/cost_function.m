function [J, grad] = cost_function(params, X, y, lambda, ...
  input_layer_size, hidden_layer_size, ...
  output_layer_size)

% params -> vector containing the weights from the two matrices
%           Theta1 and Theta2 in an unrolled form (as a column vector)
% X -> the feature matrix containing the training examples
% y -> a vector containing the labels (from 1 to 10) for each
%      training example
% lambda -> the regularization constant/parameter
% [input|hidden|output]_layer_size -> the sizes of the three layers

% J -> the cost function for the current parameters
% grad -> a column vector with the same length as params
% These will be used for optimization using fmincg

% TODO1: get Theta1 and Theta2 (from params). Hint: reshape
  delim = hidden_layer_size * (input_layer_size + 1);
  Theta1 = reshape(params(1:delim), [hidden_layer_size, input_layer_size+1]);
  Theta2 = reshape(params(delim+1:end), [output_layer_size, hidden_layer_size+1]);
  % TODO2: Forward propagation

  m = size(X, 1);
  a1 = X';
  a1 = [ones(1, m); a1];
  z2 = Theta1*a1;
  a2 = sigmoid(z2);
  a2 = [ones(1, m); a2];
  z3 = Theta2*a2;
  a3 = sigmoid(z3);

  %transformarea din label-uri in activarile iesirilor
  y_out = zeros(output_layer_size, m);
  for i = 1:m
    y_out(y(i), i) = 1;
  end
  % TODO3: Compute the error in the output layer and perform backpropagation
  err3 = a3-y_out;
  grad2 = err3 * a2';
  err2 = (Theta2'*err3) .* (a2.*(1-a2));
  err2 = err2(2:end, :);
  grad1 = err2*a1';
  % TODO4: Determine the gradients
  grad1 = 1/m*grad1;
  grad2 = 1/m*grad2;
  grad1(:, 2:end) = grad1(:, 2:end) + (lambda/m)*Theta1(:, 2:end);
  grad2(:, 2:end) = grad2(:, 2:end) + (lambda/m)*Theta2(:, 2:end);
  % TODO5: Final J and grad
  grad = [grad1(:); grad2(:)];
  J = (1/m) * sum(sum((-y_out).*log(a3) - (1 - y_out) .* log(1 - a3)));
  J = J+(lambda / (2 * m)) * sum(sum(Theta1(:, 2 : end) .^ 2));
  J = J+(lambda / (2 * m)) * sum(sum(Theta2(:, 2 : end) .^ 2));
end
