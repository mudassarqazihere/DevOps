# DevOps
I'm working toward a career as a DevOps and cloud engineer, and this repository is my learning log and project workspace. Everything here is something I wrote and ran myself: Linux notes, Bash scripts, Python practice, and small projects like system monitors and AWS automation.

It's a work in progress. I commit regularly, fix my mistakes in the open, and add new topics as I learn them.

[![ShellCheck](https://github.com/mudassarqazihere/DevOps/actions/workflows/shellcheck.yml/badge.svg)](https://github.com/mudassarqazihere/DevOps/actions/workflows/shellcheck.yml)
[![AWS Script Check](https://github.com/mudassarqazihere/DevOps/actions/workflows/aws-script-check.yml/badge.svg)](https://github.com/mudassarqazihere/DevOps/actions/workflows/aws-script-check.yml)

## Contents
- [`amazon/`](amazon/): AWS files, configurations, projects and more
- [`python/`](python/): Python practice scripts, one per topic
- [`linux-bash`](linux-bash/): Linux notes, system scripts and commands
- [`projects/`](projects/): Project files containing linux, bash, python, AWS and others

## CI
Every push and pull request runs [ShellCheck](https://www.shellcheck.net/) on the Bash scripts using GitHub Actions. The pipeline fails only on errors.

`ShellCheck:` Review all Bash scripts for errors.

`AWS Script Check:` Checks the AWS scripts for syntax and ShellCheck errors, and scans the repo for leaked keys.

The workflow files are in `.github/workflows/`. The checks don't run anything against AWS, so no credentials are stored in the repo.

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