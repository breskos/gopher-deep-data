# gopher-deep-data

Data for the use cases of [gopher-deep](https://github.com/breskos/gopher-deep). Every folder holds the data of one task, and the results below show what the library achieves on it, next to a simple method that needs no network.

## Use cases

| Folder | Task | Data |
| --- | --- | --- |
| [images/digits](images/digits) | Recognize digits | generated |
| [images/few-photos](images/few-photos) | Ants or bees, with 244 photos and a pretrained network | real, to download |
| [sequences/bike-demand](sequences/bike-demand) | Forecast rented bikes three hours ahead | real |
| [sensors/machine-faults](sensors/machine-faults) | Recognize faults from vibration | generated |
| [sensors/activity](sensors/activity) | Recognize movements with a smartphone | real, to download |
| [text/reviews](text/reviews) | Positive or negative | real |
| [text/fairy-tales](text/fairy-tales) | Predict the next character | real |

## Results

On test data that the networks have not seen. The settings were chosen once and not tuned.

| Use case | gopher-deep | Simple method | |
| --- | ---: | --- | --- |
| images/digits | 100.0 % right | 73.0 %, most similar mean image | works |
| images/few-photos | 94.1 % right | 45.8 %, most frequent class of the training data | works |
| sequences/bike-demand | off by 37 bikes | off by 76, same hour one week before | works |
| sensors/machine-faults | 85.3 % right | 46.8 %, mean and strength of the signal | works |
| sensors/activity | 93.4 % right | 72.7 %, mean and strength of the signals | works |
| text/reviews | 84.1 % right | 81.1 %, counting words (naive Bayes) | small gain |
| text/fairy-tales | 56.9 % right | 60.9 %, counting what follows the last 7 characters | **does not pay off** |

- **Few photos:** 144 of 153 are right. With so few test photos, the true value can be anywhere between 89 % and 97 %.
- **Reviews:** with 2,386 short sentences, a network can learn little more than which words are positive. The test has 593 sentences, so a difference of three points can partly be luck.
- **Fairy tales:** half a million characters are not enough for a transformer. Five times the parameters and three minutes of training do not change that: on a part of the training text, 59.7 % against 61.4 % for counting. It writes lines that look like a tale but make no sense: *"Once upon a time with his father. And he could not it was daughter, and said: 'The morning more the forest than carried the fire"*.

## Speed

Measured on an Apple M4 with Go 1.27. Training uses all cores, a prediction is for one sample on one core. PyTorch 2.8 trains the same architectures with the same batches and number of steps, with one or four threads, whichever is faster.

| Use case | Training | without assembly | PyTorch | Prediction | without assembly | PyTorch |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| images/digits | 3.8 s | 6.0 s | 6.7 s | 25 µs | 51 µs | 59 µs |
| images/few-photos | 2.9 s | 7.5 s | | 54 ms | 139 ms | 11 ms |
| sequences/bike-demand | 3.2 s | 4.5 s | 7.5 s | 36 µs | 46 µs | 152 µs |
| sensors/machine-faults | 1.2 s | 2.1 s | 2.5 s | 15 µs | 47 µs | 47 µs |
| sensors/activity | 3.1 s | 5.5 s | 6.8 s | 19 µs | 60 µs | 50 µs |
| text/reviews | 0.6 s | 0.9 s | 1.5 s | 6 µs | 15 µs | 23 µs |
| text/fairy-tales | 29 s | 43 s | 14 s | 590 µs | 1000 µs | 245 µs |

Small networks train about twice as fast as in PyTorch. Large ones do not: ResNet-18 takes 5 times as long for a photo and the transformer twice as long to train. "Without assembly" is a build with `-tags purego`, as on processors for which gopher-deep has no kernels.

## Using the data

Check out this repository next to gopher-deep. In gopher-deep, print the table or run the tests, which fail if a result gets worse:

```bash
go run ./internal/cmd/usecases -data ../gopher-deep-data
GOPHER_DEEP_DATA=$PWD/../gopher-deep-data go test -v ./internal/usecases
```

Add names such as `text/reviews` to the first command to run only these. Both take about two minutes and skip the two use cases that need a download until the files are there:

```bash
./fetch.sh photos     # 94 MB, for images/few-photos
./fetch.sh activity   # 61 MB, for sensors/activity
```

The script checks that the files are the ones used here. They are not part of this repository because the license of the photos is unclear and that of the sensor data contradicts itself; the README of each folder explains it.

Every score above comes out the same again on the same type of computer, because all seeds are fixed. What the results say about gopher-deep, and what not, is in its guide on [results](https://github.com/breskos/gopher-deep/blob/main/docs/results.md).

The code in `internal/usecases` is a good starting point for your own data.

## Reproducing the files

In gopher-deep, with the downloads that the folders name:

```bash
go run ./internal/cmd/gendata -out ../gopher-deep-data -bikes hour.csv -reviews "sentiment labelled sentences" -grimm pg2591.txt
```

Without the last three flags, it writes only the generated data. All seeds are fixed.

## Licence

The generated data is under the Apache License 2.0, see [LICENSE](LICENSE). Bike demand and reviews are under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), the fairy tales are in the public domain in the United States. The README of each folder names the source and all changes.
