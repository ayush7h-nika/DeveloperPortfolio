# System Profile

| Component | Specification |
| --- | --- |
| CPU Model Name and Cores | AMD Ryzen 7 170 with Radeon Graphics (16 logical CPUs / threads) |
| Total RAM and Available RAM | 7.4 GiB total, 6.9 GiB available |
| Primary Storage Size and Type | 1 TB virtual disk (`sdd`, WSL2 / host SSD-backed storage) |
| Operating System and Kernel Version | GNU/Linux (WSL2), Kernel `6.18.58.1-microsoft-standard-WSL2` (`x86_64`) |

## Binary Number Representation

### Converting Decimal 75 to Binary

Repeatedly divide by `2` and record the remainder at each step:

- `75 ÷ 2 = 37` remainder `1`
- `37 ÷ 2 = 18` remainder `1`
- `18 ÷ 2 = 9` remainder `0`
- `9 ÷ 2 = 4` remainder `1`
- `4 ÷ 2 = 2` remainder `0`
- `2 ÷ 2 = 1` remainder `0`
- `1 ÷ 2 = 0` remainder `1`

Reading the remainders from bottom to top gives **`1001011`**.

### Converting Binary `110101` to Decimal

Using positional weights (powers of `2` from right to left):

- `(1 × 2^5) + (1 × 2^4) + (0 × 2^3) + (1 × 2^2) + (0 × 2^1) + (1 × 2^0)`
- `= (1 × 32) + (1 × 16) + (0 × 8) + (1 × 4) + (0 × 2) + (1 × 1)`
- `= 32 + 16 + 0 + 4 + 0 + 1`
- `= 53`

### Why Computers Use Binary Internally

Digital circuits reliably distinguish two stable voltage states (such as low/off and high/on), making binary (`0` and `1`) simple, fast, and resistant to electrical noise.
