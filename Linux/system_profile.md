# System Profile

| Component | Specification |
|-----------|---------------|
| CPU Model | REPLACE |
| CPU Cores | REPLACE (physical / logical) |
| Total RAM | REPLACE GB |
| Available RAM | REPLACE GB |
| Primary Storage | REPLACE (size, SSD or HDD) |
| Operating System | REPLACE |
| Kernel / Version | REPLACE (from uname -a) |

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

Reading the remainders from bottom to top: **75 (decimal) = 1001011 (binary)**.

Check: 64 + 8 + 2 + 1 = 75.

### Binary 110101 to decimal (positional weights)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Weight | 2^5 = 32 | 2^4 = 16 | 2^3 = 8 | 2^2 = 4 | 2^1 = 2 | 2^0 = 1 |
| Value | 32 | 16 | 0 | 4 | 0 | 1 |

32 + 16 + 0 + 4 + 0 + 1 = **53**, so 110101 (binary) = 53 (decimal).

### Why binary?

Computers use binary because digital circuits only have to tell two voltage states (on and off) apart, which keeps hardware simple, fast and reliable.
