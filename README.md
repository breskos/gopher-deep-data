# gopher-deep-data

Data for the use cases of [gopher-deep](https://github.com/breskos/gopher-deep). Every folder holds the data of one task, and the results below show what the library achieves on it, next to a simple method that needs no network.

## Use cases

| Folder | Task | Data |
| --- | --- | --- |
| [images/digits](images/digits) | Recognize digits | generated |
| [images/few-photos](images/few-photos) | Ants or bees, with 244 photos and a pretrained network | real, to download |
| [images/cifar10](images/cifar10) | Ten kinds of things on small photos, a well-known benchmark | real, to download |
| [sequences/bike-demand](sequences/bike-demand) | Forecast rented bikes three hours ahead | real |
| [sensors/machine-faults](sensors/machine-faults) | Recognize faults from vibration | generated |
| [sensors/machine-faults](sensors/machine-faults) `/unusual` | Notice faults after learning only from healthy machines | the same |
| [sensors/activity](sensors/activity) | Recognize movements with a smartphone | real, to download |
| [text/reviews](text/reviews) | Positive or negative | real |
| [text/fairy-tales](text/fairy-tales) | Predict the next character | real |

## Results

On test data that the networks have not seen. The settings were chosen once and not tuned.

| Use case | gopher-deep | Simple method | |
| --- | ---: | --- | --- |
| images/digits | 100.0 % right | 73.0 %, most similar mean image | works |
| images/few-photos | 94.1 % right | 45.8 %, most frequent class of the training data | works |
| images/cifar10 | 90.1 % right | 27.7 %, most similar mean image | works |
| sequences/bike-demand | off by 37 bikes | off by 76, same hour one week before | works |
| sensors/machine-faults | 85.5 % right | 46.8 %, mean and strength of the signal | works |
| sensors/machine-faults/unusual | 82.5 % of pairs in the right order | 80.6 %, strength of the signal | small gain |
| sensors/activity | 93.3 % right | 72.7 %, mean and strength of the signals | works |
| text/reviews | 84.5 % right | 81.1 %, counting words (naive Bayes) | small gain |
| text/fairy-tales | 56.9 % right | 60.9 %, counting what follows the last 7 characters | **does not pay off** |

- **Few photos:** 144 of 153 are right. With so few test photos, the true value can be anywhere between 89 % and 97 %.
- **Unusual machines:** of 100 pairs of a healthy and a faulty machine, the faulty one is judged as more unusual in 82.5. The detector has never seen a fault. If you have examples of them, recognize them as in the line above: that is much better.
- **Reviews:** with 2,386 short sentences, a network can learn little more than which words are positive. The test has 593 sentences, so a difference of three points can partly be luck.
- **Fairy tales:** half a million characters are not enough for a transformer. Five times the parameters and three minutes of training do not change that: on a part of the training text, 59.7 % against 61.4 % for counting. It writes lines that look like a tale but make no sense: *"Once upon a time with his father. And he could not it was daughter, and said: 'The morning more the forest than carried the fire"*.

## Speed

Measured with gopher-deep 1.27 and Go 1.27 on an Apple M4. Training uses all cores, a prediction is for one sample on one core. "Without assembly" is a build with `-tags purego`, which is the speed on processors for which gopher-deep has no kernels. Times vary by 10 to 20 % between runs.

| Use case | Training | without assembly | Prediction | without assembly |
| --- | ---: | ---: | ---: | ---: |
| images/digits | 3.1 s | 3.6 s | 33 µs | 50 µs |
| images/few-photos | 2.8 s | 9.0 s | 24 ms | 146 ms |
| images/cifar10 | 59 min | | 1.5 ms | |
| sequences/bike-demand | 4.7 s | 4.6 s | 156 µs | 39 µs |
| sensors/machine-faults | 0.5 s | 1.9 s | 19 µs | 53 µs |
| sensors/activity | 2.8 s | 4.3 s | 21 µs | 59 µs |
| text/reviews | 0.6 s | 0.6 s | 8 µs | 17 µs |
| text/fairy-tales | 14 s | 34 s | 385 µs | 745 µs |

## Using the data

Check out this repository next to gopher-deep. In gopher-deep, print the table or run the tests, which fail if a result gets worse:

```bash
go run ./internal/cmd/usecases -data ../gopher-deep-data
GOPHER_DEEP_DATA=$PWD/../gopher-deep-data go test -v ./internal/usecases
```

Add names such as `text/reviews` to the first command to run only these. Both take about two minutes and skip the use cases that need a download until the files are there:

```bash
./fetch.sh photos     # 94 MB, for images/few-photos
./fetch.sh activity   # 61 MB, for sensors/activity
./fetch.sh cifar10    # 162 MB, for images/cifar10
```

`images/cifar10` trains for about an hour and only runs if you name it, or in the tests with `GOPHER_DEEP_SLOW=1`.

The script checks that the files are the ones used here. They are not part of this repository because the license of the photos is unclear, CIFAR-10 has none and that of the sensor data contradicts itself; the README of each folder explains it.

Every score above comes out the same again on the same type of computer, because all seeds are fixed. What the results say about gopher-deep, and what not, is in its guide on [results](https://github.com/breskos/gopher-deep/blob/main/docs/results.md).

The code in `internal/usecases` is a good starting point for your own data.

## Reproducing the files

In gopher-deep, with the downloads that the folders name:

```bash
go run ./internal/cmd/gendata -out ../gopher-deep-data -bikes hour.csv -reviews "sentiment labelled sentences" -grimm pg2591.txt
```

Without the last three flags, it writes only the generated data. All seeds are fixed.

## License

The generated data is under the Apache License 2.0, see [LICENSE](LICENSE). Bike demand and reviews are under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), the fairy tales are in the public domain in the United States. The README of each folder names the source and all changes.
