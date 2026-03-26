# Top zLog

A lightweight Bash Linux utility to analyze the frequency of values in JSON-formatted log files.

## Overview

Top zLog parses log files, extracts values for a specified JSON key, and displays a ranked list of the most frequent entries. It's perfect for identifying top IP addresses, hostnames, or error types in high-volume logs.

## Usage

```bash
./top_zlog.sh <field_name> <log_path> [num_lines]
```

### Arguments
- `<field_name>`: The JSON key to extract (e.g., ip, host, status).
- `<log_path>`: Path to the log file.
- `[num_lines]`: (Optional) Number of top entries to show. Default is 10.

### Example

```bash
./top_zlog.sh host /path/to/logs/data.log 3
```

output:
```shell
--- Top 3 by field 'host' ---
   2516 www.google.com.
    516 google.com.
    481 youtubei.googleapis.com.
```


