# DevOps
Hands-on practice for my Cloud and DevOps learning path.

[![ShellCheck](https://github.com/mudassarqazihere/DevOps/actions/workflows/shellcheck.yml/badge.svg)](https://github.com/mudassarqazihere/DevOps/actions/workflows/shellcheck.yml)

## Contents
- [`myscripts/`](myscripts/): Bash scripts, one per topic (variables, conditions, loops, arrays, CSV ) etc
- [`python/`](python/): Python practice scripts, one per topic
- [`linux/`](linux/): Linux notes, system scripts and commands
- [`projects/`](projects/): Project files containing linux, bash, python and others

## CI
Every push and pull request runs [ShellCheck](https://www.shellcheck.net/) on the Bash scripts using GitHub Actions. The pipeline fails only on errors.

## Structure
```
├── linux                             # Linux notes, commands and sample logs
│   ├── README.md
│   ├── commands.txt
│   └── ...
├── myscripts                         # One small script per Bash topic
│   ├── 01_basic.sh
│   ├── 02_comments.sh
│   └── ...
├── projects                          # Finished Bash projects
│   ├── README.md
│   ├── archive_project.sh
│   ├── user_signup.sh
│   └── ...
├── python                            # Python practice scripts
│   ├── README.md
│   ├── disk_usage.py
│   └── ...
└── README.md
'''