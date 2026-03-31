# OSS Audit — VLC Media Player

**Student Name:** [Your Name]  
**Registration Number:** [Your Roll Number]  
**Course:** Open Source Software | Units 1–5  
**Chosen Software:** VLC Media Player  
**License Audited:** GNU GPL v2 / GNU LGPL v2.1  

---

## About This Project

This repository contains the complete capstone submission for the Open Source Software course audit. The project audits **VLC Media Player** — one of the most widely used open-source applications in the world — across five dimensions: origin story, license analysis, ethical reflection, Linux footprint, and ecosystem mapping.

Alongside the written report, five shell scripts are included that demonstrate practical Linux and shell scripting skills.

---

## Repository Structure

```
oss-audit-[rollnumber]/
│
├── README.md                        ← This file
├── script1_system_identity.sh       ← System Identity Report
├── script2_package_inspector.sh     ← FOSS Package Inspector
├── script3_disk_auditor.sh          ← Disk and Permission Auditor
├── script4_log_analyzer.sh          ← Log File Analyzer
└── script5_manifesto.sh             ← Open Source Manifesto Generator
```

The project report PDF is submitted separately on the VITyarthi portal.

---

## Script Descriptions

### Script 1 — System Identity Report (`script1_system_identity.sh`)
Displays a formatted system identity banner showing the Linux distribution, kernel version, logged-in user, hostname, system uptime, and current date/time. Concludes with a note on the GPL license covering both VLC and the Linux OS.

**Concepts:** Variables, `echo`, command substitution `$()`, `/etc/os-release` parsing, output formatting.

### Script 2 — FOSS Package Inspector (`script2_package_inspector.sh`)
Checks whether VLC (or any specified package) is installed on the system, retrieves version and license metadata using `rpm -qi` or `dpkg`, and uses a `case` statement to print a philosophy note about the package.

**Concepts:** `if-then-else`, `case` statement, `rpm -qi` / `dpkg -l`, pipe with `grep`, `command -v` for tool detection.

### Script 3 — Disk and Permission Auditor (`script3_disk_auditor.sh`)
Loops through a list of key Linux system directories and reports each one's permissions, owner, group, and disk usage. Then performs a dedicated check for VLC-specific directories.

**Concepts:** `for` loop, arrays `${DIRS[@]}`, `ls -ld`, `awk` field extraction, `du -sh`, directory existence test `[ -d ]`.

### Script 4 — Log File Analyzer (`script4_log_analyzer.sh`)
Reads a log file line by line using a `while read` loop, counts occurrences of a keyword (default: `error`), and prints the last 5 matching lines. Accepts the log file path and keyword as command-line arguments.

**Concepts:** `while IFS= read -r`, command-line arguments `$1` `$2`, counter variables, `grep -i`, file tests `[ -f ]` `[ -s ]`, `tail`.

### Script 5 — Open Source Manifesto Generator (`script5_manifesto.sh`)
Asks the user three questions interactively, then generates a personalised open-source philosophy statement and saves it to a timestamped `.txt` file. Demonstrates the alias concept as a comment.

**Concepts:** `read -p`, string concatenation, output redirection `>` and `>>`, `date` command, `cat`, alias concept.

---

## How to Run Each Script on Linux

### Prerequisites
- A Linux system (Ubuntu, Fedora, Debian, Arch, or any major distribution)
- Bash shell (pre-installed on all Linux systems)
- For Script 2: VLC installed (`sudo apt install vlc` or `sudo dnf install vlc`)
- For Script 4: A readable log file (e.g., `/var/log/syslog`)

### Setup — Make scripts executable

```bash
# Clone the repository
git clone https://github.com/[your-username]/oss-audit-[rollnumber].git
cd oss-audit-[rollnumber]

# Make all scripts executable
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto.sh
```

### Run Script 1 — System Identity Report
```bash
./script1_system_identity.sh
```

### Run Script 2 — FOSS Package Inspector
```bash
# Check VLC (default)
./script2_package_inspector.sh

# Check a different package
./script2_package_inspector.sh firefox
./script2_package_inspector.sh git
```

### Run Script 3 — Disk and Permission Auditor
```bash
./script3_disk_auditor.sh
```
> Note: Some directories (like `/var/log`) may require `sudo` for accurate size reporting.

### Run Script 4 — Log File Analyzer
```bash
# Basic usage (searches for "error" by default)
./script4_log_analyzer.sh /var/log/syslog

# Search for a specific keyword
./script4_log_analyzer.sh /var/log/syslog warning
./script4_log_analyzer.sh /var/log/auth.log failed
```

### Run Script 5 — Open Source Manifesto Generator
```bash
./script5_manifesto.sh
```
> The script will ask you three interactive questions and generate a `.txt` file in the current directory.

---

## Dependencies

| Script | Dependencies |
|--------|-------------|
| Script 1 | `uname`, `whoami`, `uptime`, `date`, `hostname` — all standard Linux utilities |
| Script 2 | `rpm` (Fedora/RHEL) or `dpkg`/`apt-cache` (Debian/Ubuntu); VLC installed |
| Script 3 | `ls`, `awk`, `du` — all standard Linux utilities |
| Script 4 | `grep`, `tail`, `wc` — all standard Linux utilities; a readable log file |
| Script 5 | `date`, `cat` — all standard Linux utilities |

All dependencies are available by default on any standard Linux installation. No additional packages need to be installed to run the scripts.

---

## Notes

- All scripts include inline comments explaining each section.
- Scripts 1–3 and 5 run without any arguments.
- Script 4 requires a log file path as an argument.
- Scripts have been written to be portable across both RPM-based (Fedora, CentOS) and Debian-based (Ubuntu, Mint) distributions.

---

## License

This project submission is for academic purposes under the VITyarthi OSS NGMC course. The shell scripts in this repository are released under the MIT License for reuse and adaptation.
