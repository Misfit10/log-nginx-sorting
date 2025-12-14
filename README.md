# Nginx Log Analysis Script

## Overview
This project contains a simple shell script that analyzes an **Nginx access log file** and extracts useful traffic insights.  
It is designed using standard Linux utilities (`awk`, `sort`, `uniq`) and works on large log files efficiently.

This script is commonly used in **Linux, Cloud Engineer, SRE, and Production Support** environments for quick log analysis.

---

## Features
The script provides the following information from an Nginx access log:

- Top 5 IP addresses with the most requests
- Top 5 most requested paths (URLs)
- Top 5 HTTP response status codes
- Top 5 user agents

---

## Prerequisites
- Linux / Unix-based system
- Bash shell
- Standard utilities: `awk`, `sort`, `uniq`, `head`

These tools are available by default on most Linux distributions.

---

## File Structure
```text
.
├── log_analysis.sh
├── nginx-access.log
└── README.md
Script Usage
1. Make the script executable
bash
Copy code
chmod +x log_analysis.sh
2. Run the script
bash
Copy code
./log_analysis.sh nginx-access.log


#Project URL

https://roadmap.sh/projects/nginx-log-analyser
