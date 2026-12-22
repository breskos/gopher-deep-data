# Machine faults

The vibration of rotating machines, 128 values at 1000 per second. 3,000 recordings for training and 1,000 for testing, 750 and 250 of each state:

| State | Vibration |
| --- | --- |
| `ok` | weak, with the speed of rotation |
| `imbalance` | strong, with the speed of rotation |
| `looseness` | also at two and three times the speed |
| `bearing` | short impacts that ring at a high frequency |

Speed, load and noise differ from recording to recording, so the strength alone says little. The data is generated with a simple physical model; it looks like sensor data but is not measured. Some recordings cannot be told apart: a weak imbalance under low load looks like a healthy machine under high load.

Columns: `state`, `v0` to `v127`.
