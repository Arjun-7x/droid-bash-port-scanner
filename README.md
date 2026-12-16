# ⚡ DROID
### Bash-Based TCP Port Scanner

**DROID** is a lightweight command-line TCP port scanner developed using Bash scripting. It automates TCP connection checks across a specified port range to identify accessible ports on a target IPv4 address.

```text
██████╗ ██████╗  ██████╗ ██╗██████╗
██╔══██╗██╔══██╗██╔═══██╗██║██╔══██╗
██║  ██║██████╔╝██║   ██║██║██║  ██║
██║  ██║██╔══██╗██║   ██║██║██║  ██║
██████╔╝██║  ██║╚██████╔╝██║██████╔╝
╚═════╝ ╚═╝  ╚═╝ ╚═════╝ ╚═╝╚═════╝

          DROID by Arjun
          BUILD 1.0
```

## Overview

DROID was built as a hands-on project to explore Bash scripting, TCP networking, and Linux-based network reconnaissance.

Instead of relying entirely on existing scanning utilities, this project implements basic TCP connection scanning through Bash's built-in `/dev/tcp` functionality.

## Features

- **TCP Port Scanning:** Checks TCP connectivity across a specified port range.
- **IPv4 Validation:** Validates the target IP address.
- **Port Range Validation:** Ensures ports fall within the valid range of 1–65535.
- **Open Port Detection:** Identifies ports accepting TCP connections.
- **Timeout Handling:** Handles connections that exceed the configured timeout.
- **Scan Summary:** Displays scanning statistics and results.

## Technologies Used

| Technology | Purpose |
|---|---|
| Bash | Core scripting language |
| Linux | Execution environment |
| TCP/IP | Network communication |
| `/dev/tcp` | TCP connection handling |

## Installation

Clone the repository:

```bash
git clone https://github.com/YOUR-USERNAME/DROID-Bash-Port-Scanner.git
```

Navigate into the project:

```bash
cd DROID-Bash-Port-Scanner
```

Give execution permission:

```bash
chmod +x droid.sh
```

## Usage

```bash
./droid.sh <TARGET_IP> <START_PORT> <END_PORT>
```

### Example

```bash
./droid.sh 192.168.56.102 1 1000
```

Replace the example IP with your authorized target.

## How It Works

1. Accepts the target IPv4 address and port range.
2. Validates user-supplied arguments.
3. Iterates through the specified port range.
4. Attempts TCP connections to individual ports.
5. Classifies connection results.
6. Displays discovered open ports and scan statistics.

## Project Structure

```text
DROID/
├── droid.sh
├── README.md
└── screenshots/
    └── scan-output.png
```

## Technical Limitations

- Performs TCP connect checks, not SYN scanning.
- Does not perform service or version detection.
- Scans ports sequentially.
- Results depend on network conditions, firewall rules, and timeout configuration.

## Future Development

- Service identification.
- Parallel port scanning.
- Scan result export.
- IPv6 support.
- Multiple target support.

## Disclaimer

DROID is developed for educational purposes and authorized security testing only.

Only scan systems and networks for which you have explicit permission.

## Author

**Arjun**

Cybersecurity Enthusiast | Bash Developer

---

*Building. Breaking. Learning. Repeating.*
