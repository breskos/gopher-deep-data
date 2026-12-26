# Activity

Walking, stairs up, stairs down, sitting, standing or lying? 2.56 seconds of the acceleration and rotation sensors of a smartphone, 128 values of 9 signals. 7,352 recordings of 21 people for training and 2,947 of 9 other people for testing.

The files are **not in this repository**: the README of the data set prohibits commercial use, although its page names the license CC BY 4.0. Load them with `./fetch.sh activity` in the root of this repository, which also checks that they are the files of our results. Or download [Human Activity Recognition Using Smartphones](https://archive.ics.uci.edu/dataset/240/human+activity+recognition+using+smartphones) (61 MB) and unpack the inner archive here, so that there is a folder `UCI HAR Dataset`.

The network gets 93.3 % of the recordings right, comparing the mean and strength of the signals 72.7 %. The people in the test do not occur in the training, so this is the accuracy for someone new.

Please cite: Davide Anguita, Alessandro Ghio, Luca Oneto, Xavier Parra and Jorge L. Reyes-Ortiz. A Public Domain Dataset for Human Activity Recognition Using Smartphones. ESANN 2013.
