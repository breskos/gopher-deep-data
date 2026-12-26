# Few photos

Ants or bees? 244 photos for training and 153 for testing. Far too few to train a network from scratch, but enough to give a pretrained ResNet-18 a new last layer.

The files are **not in this repository**, because the licenses of the photos are unclear. Load them with `./fetch.sh photos` in the root of this repository, which also checks that they are the files of our results. Or by hand:

1. `hymenoptera_data.zip` (45 MB) from the [PyTorch tutorial on transfer learning](https://docs.pytorch.org/tutorials/beginner/transfer_learning_tutorial.html). Put its folders `train` and `val` here. Delete `train/ants/imageNotFound.gif`, which is not a photo.
2. `model.safetensors` (47 MB, BSD 3-Clause license) from [timm/resnet18.tv_in1k](https://huggingface.co/timm/resnet18.tv_in1k).

The network gets 144 of the 153 test photos right, 94.1 %. Only its last layer was trained. With so few test photos, the true value can be anywhere between 89 % and 97 %.

Your own photos work the same way: one folder per class.
