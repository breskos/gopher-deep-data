# CIFAR-10

60,000 small color photos, 32×32 pixels, of ten kinds of things: airplane, automobile, bird, cat, deer, dog, frog, horse, ship and truck. 50,000 are for training and 10,000 for testing, the same number of each kind. It is one of the best known benchmarks for image recognition, so you can compare the result with many others.

From *Learning Multiple Layers of Features from Tiny Images*, Alex Krizhevsky, 2009, [cs.toronto.edu/~kriz/cifar.html](https://www.cs.toronto.edu/~kriz/cifar.html).

The files are **not in this repository**, because they come without a license. Load the binary version (162 MB) with `./fetch.sh cifar10` in the root of this repository, which also checks that it is the file of our results.

Every photo takes 3,073 bytes: its class, then all red, all green and all blue values.

A ResNet with 272,474 parameters gets 90.1 % of the test photos right after 30 epochs, about one hour on all cores of an Apple M4. Training photos are shifted by up to 4 pixels and mirrored at random. The authors of the [paper on residual networks](https://arxiv.org/abs/1512.03385) report 91.25 % for a network of the same size, trained about five times as long. Comparing with the mean photo of every class gets 27.7 % right.
