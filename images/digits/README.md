# Digits

Generated images of the digits 0 to 9: 28×28 gray pixels, with random position, size, thickness and noise. 10,000 for training and 2,000 for testing, in the file format of MNIST. They are easier than handwriting: a network should get nearly all of them right.

```go
set, err := data.MNIST("train-images-idx3-ubyte.gz", "train-labels-idx1-ubyte.gz")
```

Replace the four files with those of MNIST or Fashion-MNIST, which have the same names, to train on real images.
