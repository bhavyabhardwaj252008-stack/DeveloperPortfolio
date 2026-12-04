# System Profile

| Component | Specification |
|-----------|---------------|
| CPU Model | 13th Gen Intel(R) Core(TM) i5-13450HX |
| CPU Cores | 10 |
| Total RAM | 15.6 GB |
| Available RAM | 4.1 GB |
| Primary Storage | 477 GB (SSD) |
| Operating System | Microsoft Windows 11 Home Single Language |
| Kernel Version | 3.6.10-5a1665c8.x86_64 |

## Binary Number Representation

### Decimal 75 to binary (repeated division by 2)

| Step | Division | Quotient | Remainder |
|------|----------|----------|-----------|
| 1 | 75 / 2 | 37 | 1 |
| 2 | 37 / 2 | 18 | 1 |
| 3 | 18 / 2 | 9 | 0 |
| 4 | 9 / 2 | 4 | 1 |
| 5 | 4 / 2 | 2 | 0 |
| 6 | 2 / 2 | 1 | 0 |
| 7 | 1 / 2 | 0 | 1 |

Reading the remainders bottom to top: **75 = 1001011** in binary.

### Binary 110101 to decimal (positional weights)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Weight | 2^5=32 | 2^4=16 | 2^3=8 | 2^2=4 | 2^1=2 | 2^0=1 |

32 + 16 + 0 + 4 + 0 + 1 = **53**

### Why binary?
Computers use binary because their circuits have two reliable states (on/off), which makes hardware simple, fast and resistant to noise.
