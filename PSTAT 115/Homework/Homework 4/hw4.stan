

// The output data is stored in an array 'y' of length 'N' that ranges from 0, 1. 
//So the model will have binarized outcomes
// and the input vector 'x' is of length 'N'
data {
  int<lower=0> N;
  vector[N] x;
  array[N] int<lower=0, upper=1> y;
}

// The parameters accepted by the model. Our model
// accepts two parameters 'alpha' and 'beta'.
parameters {
  real alpha;
  real beta;
}

// The model to be estimated. We model the output
// 'y' to be take an inverse logit regression 
// and standard deviation 'sigma'.
model {
  y ~ bernoulli_logit(alpha + beta * x);
}

