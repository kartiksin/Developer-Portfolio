# System Profile

**Student:** Kartik Singh  
**Roll number:** 2601730395  
**Programme:** B.Tech — CSE (Artificial Intelligence and Machine Learning)  
**University:** K.R. Mangalam University  
**Batch:** 2025–2029

> **Important:** Fill the specification column using the output from your own Ubuntu/WSL computer. Do not copy another computer's specifications.

## Hardware and operating system

| Component | Specification (fill with your actual output) |
|---|---|
| CPU model name | `[Run: lscpu]` |
| Number of CPU cores | `[Run: lscpu; check CPU(s) and Core(s) per socket]` |
| Total RAM | `[Run: free -h]` |
| Available RAM | `[Run: free -h; use the available column]` |
| Primary storage size | `[Run: lsblk]` |
| Primary storage type (SSD/HDD) | `[Check the device and its rotational flag; see guide below]` |
| Operating system | `[Run: cat /etc/os-release]` |
| Kernel version | `[Run: uname -r]` |

### Commands used

```bash
lscpu
free -h
lsblk -o NAME,SIZE,TYPE,ROTA,MODEL
cat /etc/os-release
uname -a
```

For `lsblk`, `ROTA=0` generally indicates non-rotational storage (SSD); `ROTA=1` indicates rotational storage (HDD). In a virtual machine or WSL, the reported device may not reliably reveal the physical drive type. If so, write “Not exposed by WSL” rather than guessing.

## Binary Number Representation

### Decimal 75 to binary

Repeated division by 2:

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Read the remainders from bottom to top:

**75₁₀ = 1001011₂**

### Binary 110101 to decimal

Use positional weights from right to left, starting at power 0:

```text
110101₂
= (1 × 2⁵) + (1 × 2⁴) + (0 × 2³)
  + (1 × 2²) + (0 × 2¹) + (1 × 2⁰)
= 32 + 16 + 0 + 4 + 0 + 1
= 53₁₀
```

### Why computers use binary

Computers use binary because digital electronic circuits can reliably represent two distinct states, commonly interpreted as 0 and 1.

## Evidence

Add your genuine terminal screenshot to `Screenshots/linux_commands.png` and reference it here after capturing it.
