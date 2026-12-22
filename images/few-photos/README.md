# Few photos

Ants or bees? 244 photos for training and 153 for testing. Far too few to train a network from scratch, but enough to give a pretrained ResNet-18 a new last layer.

The files are **not in this repository**, because the licenses of the photos are unclear. Download them yourself:

1. `hymenoptera_data.zip` (45 MB) from the [PyTorch tutorial on transfer learning](https://docs.pytorch.org/tutorials/beginner/transfer_learning_tutorial.html). Put its folders `train` and `val` here.
2. `model.safetensors` (47 MB, BSD license) from [timm/resnet18.tv_in1k](https://huggingface.co/timm/resnet18.tv_in1k).

Your own photos work the same way: one folder per class.
