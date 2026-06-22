function [classes] = predict_classes(X, weights, ...
                  input_layer_size, hidden_layer_size, ...
                  output_layer_size)
  % X -> the test examples for which the classes must be predicted
  % weights -> the trained weights (after optimization)
  % [input|hidden|output]_layer_size -> the sizes of the three layers
  
  % classes -> a vector with labels from 1 to 10 corresponding to
  %            the test examples given as parameter
  
  delim = hidden_layer_size * (input_layer_size + 1);
  Theta1 = reshape(weights(1:delim), [hidden_layer_size, input_layer_size+1]);
  Theta2 = reshape(weights(delim+1:end), [output_layer_size, hidden_layer_size+1]);

  %forward propagation
  m = size(X, 1);
  a1 = X';
  a1 = [ones(1, m); a1];
  z2 = Theta1*a1;
  a2 = sigmoid(z2);
  a2 = [ones(1, m); a2];
  z3 = Theta2*a2;
  a3 = sigmoid(z3);

  [~, classes] = max(a3);
  classes = classes';
end
