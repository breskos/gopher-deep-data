# Bike demand

How many bikes will be rented in three hours? Every hour of 2011 and 2012 in Washington, D.C., with the weather. The last 91 days are the test data.

| Column | Meaning |
| --- | --- |
| `time` | start of the hour |
| `hour`, `weekday` | 0 to 23; 0 is Sunday |
| `workingday` | 1 if neither weekend nor holiday |
| `weather` | 1 clear, 2 mist, 3 light rain or snow, 4 heavy rain or snow |
| `temperature`, `humidity`, `windspeed` | divided by 41 °C, 100 % and 67 |
| `bikes` | rented bikes |

Source: [Bike Sharing](https://archive.ics.uci.edu/dataset/275/bike+sharing+dataset) by Hadi Fanaee-T, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Changes: clear names, fewer columns, and 165 hours without any rental added, with the weather of the next known hour.

Fanaee-T, Hadi, and Gama, Joao. Event labeling combining ensemble detectors and background knowledge. Progress in Artificial Intelligence (2013). doi:10.1007/s13748-013-0040-3
