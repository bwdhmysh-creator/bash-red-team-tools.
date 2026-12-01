# Bash Red Team Tools

A step-by-step Bash course project: building a reconnaissance scanner from scratch, one concept at a time.

> For use only on systems you own or have written permission to test.

## Scenario

You are a junior Red Team operator preparing for an authorized internal assessment. Your team lead gives you a target and a port, and asks for a recon tool that is reliable, configurable, and professional. Before anything is scanned you build the foundations. Then you grow a small script into a complete tool, task by task:

1. Store the configuration and read input.
2. Decide and repeat (conditions and loops).
3. Reuse and structure code (functions, arguments, arrays, files).
4. Talk to the network (banners, timeouts, parallel scans, reports).
5. Make it production quality (logging, getopts, modules, validation).

Each task adds one capability. The last tasks combine all of them into one tool.

## Phases

| Phase | Tasks | Goal |
|-------|-------|------|
| 1 - Bash Foundations | 1-5 | Variables, input, conditions, loops |
| 2 - Core Scripting | 6-10 | Functions, arguments, ranges, arrays, files |
| 3 - Network Interaction | 11-15 | Parsing, banners, timeouts, parallel scans, reports |
| 4 - Advanced Bash | 16-19 | Logging, getopts, modular design, validation |

## Phase 1 - Bash Foundations

Folder: `phase1-bash-foundations/A-basics/`

| Task | Title | What it teaches | File |
|------|-------|-----------------|------|
| 1 | Variables and Reconnaissance Setup | Variables, strings, command substitution `$(...)` | `task01_recon_vars.sh` |
| 2 | User Input - Flexible Target Selection | `read -p`, `read -t`, default values `${var:-default}` | `target_input.sh` |
| 3 | Conditions - Is the Host Alive? | `if/else`, exit codes `$?`, `ping` | `host_alive.sh` |
| 4 | For Loop - Multi-Target Discovery | `for ... in`, iterating over a host list | `multi_host.sh` |
| 5 | While Loop - Retry and Monitoring Logic | `while`, counters, `$(( ))`, `break` | `retry_check.sh` |

## Phase 2 - Core Scripting

Folder: `phase2-core-scripting/`

| Task | Title | What it teaches | File |
|------|-------|-----------------|------|
| 6 | Functions - Reusable Port Check | Functions, `local`, `/dev/tcp` | `port_check.sh` |
| 7 | Command-Line Arguments - Configurable Tool | `$1`, `$2`, `$#`, usage messages, `exit 1` | `arg_scanner.sh` |
| 8 | Port Range Scanning - Loops with Arguments | Looping over a port range from arguments | `range_scan.sh` |
| 9 | Arrays - Managing Discovered Ports | Indexed arrays, storing and listing results | `array_results.sh` |
| 10 | File I/O - Reading Targets and Writing Reports | Reading target files, writing reports | `file_io_scan.sh` |

## Phase 3 - Network Interaction

Folder: `phase3-network-interaction/`

| Task | Title | What it teaches | File |
|------|-------|-----------------|------|
| 11 | String Parsing - Extracting Information | Cutting and matching text from output | `parse_banner.sh` |
| 12 | Banner Grabbing - Service Identification | Reading service banners from open ports | `banner_grab.sh` |
| 13 | Timeout and Error Handling - Robust Scanning | `timeout`, handling failures without crashing | `robust_scan.sh` |
| 14 | Parallel Execution - Speed Up the Scan | Background jobs, `wait`, limiting concurrency | `parallel_scan.sh` |
| 15 | Structured Output - Professional Reporting | Formatted, readable reports | `formatted_output.sh` |

## Phase 4 - Advanced Bash

Folder: `phase4-advanced-bash/`

| Task | Title | What it teaches | File |
|------|-------|-----------------|------|
| 16 | Logging - Building an Audit Trail | A `log()` function with timestamps | `logging_scan.sh` |
| 17 | Getopts - Professional Argument Parsing | Flags like `-t`, `-p`, `-o` with `getopts` | `getopts_scanner.sh` |
| 18 | Modular Design - Splitting Into Library Files | `source`, library files, `SCRIPT_DIR` | `recon_tool/` |
| 19 | Input Validation - Hardening Your Tool | Regex `[[ =~ ]]`, IP and port range checks | `validated_scanner.sh` |

Task 20 (Integration - Pre-Final Assembly) combines getopts, validation, parallel scanning, banners, colors and logging into one tool. It is planned.

## Usage

    chmod +x script.sh
    ./script.sh

Example:

    ./validated_scanner.sh -t 127.0.0.1 -p 20-25
