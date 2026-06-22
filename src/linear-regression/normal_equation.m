function [Theta] = normal_equation(FeatureMatrix, Y, tol, iter)
  % FeatureMatrix -> the matrix with all training examples
  % Y -> the vector with all actual values
  % tol -> the learning rate
  % iter -> the number of iterations
  % tol -> the tolerance level for convergence of the conjugate gradient method

  % Theta -> the vector of weights
  
  [m, n] = size(FeatureMatrix);
  A = FeatureMatrix' * FeatureMatrix;%o matrice de forma A = B'*B este mereu pozitiv definita
  b = FeatureMatrix' * Y;

  %rezolvarea sistemului cu metoda gradientului conjugat
  Theta = zeros(n, 1);
  r = b-A*Theta;
  direction = r;
  tol_squared = tol*tol;
  
  for k = 1:iter
    if r'*r<tol_squared
      break;
    end
    alpha = (r'*r)/(direction' * A * direction);
    Theta = Theta + alpha * direction;
    prevr = r;
    r = r - alpha * A * direction;
    beta = (r' * r)/(prevr' * prevr);
    direction = r + beta * direction;
  end
  Theta = [0; Theta];
end
