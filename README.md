# DevOps
Hands-on practice for my Cloud and DevOps learning path.

[![ShellCheck](https://github.com/mudassarqazihere/DevOps/actions/workflows/shellcheck.yml/badge.svg)](https://github.com/mudassarqazihere/DevOps/actions/workflows/shellcheck.yml)

## Contents
- [`amazon/`](amazon/): AWS files, configurations, projects and more
- [`python/`](python/): Python practice scripts, one per topic
- [`linux-bash`](linux-bash/): Linux notes, system scripts and commands
- [`projects/`](projects/): Project files containing linux, bash, python, AWS and others

## CI
Every push and pull request runs [ShellCheck](https://www.shellcheck.net/) on the Bash scripts using GitHub Actions. The pipeline fails only on errors.

## Structure
```
├── amazon                            # AWS projects, scripts and files
│   ├── README.md
│   ├── create_ec2.sh
|   └── ...
│   └── notes                         # Notes for configuration and setup
│       └── create_ec2.md
|   └── ...
├── linux-bash                        # Linux notes, commands and bash scripts
│   ├── README.md
│   ├── commands.txt
│   └── ...
├── projects                          # Finished projects for all stacks
│   ├── README.md
│   ├── archive_project.sh
│   ├── user_signup.sh
│   └── ...
├── python                            # Python practice scripts
│   ├── README.md
│   ├── disk_usage.py
│   └── ...
└── README.md
```