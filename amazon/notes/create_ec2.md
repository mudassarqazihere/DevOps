# `create_ec2.sh`

This script automates spinning up an AWS EC2 instance from the command line. It starts by making sure AWS CLI v2 is installed (installing it on Linux if missing), then calls `aws ec2 run-instances` with your chosen EC2 parameters, tags the instance with a `Name`, checks that an instance ID came back, and polls every 10 seconds until the instance reaches the `running` state.

## Configuration

1. **Set up an IAM user**: Create an IAM user in AWS with permissions to launch, tag, and describe EC2 instances (for example, `ec2:RunInstances`, `ec2:CreateTags`, and `ec2:DescribeInstances`).
2. **Generate an access key**: Create an access key pair for that IAM user in IAM security credentials, and keep the secret key out of Git and scripts.
3. **Configure AWS CLI locally**: Run `aws configure` on the machine where you execute the script, enter your access key ID, secret access key, default region, and output format, then confirm with `aws sts get-caller-identity`.
4. **Fill in the script parameters**: Open `create_ec2.sh` and set the values inside `main()` before running:
   - `AMI_ID`: The Amazon Machine Image ID for your OS.
   - `INSTANCE_TYPE`: Hardware size (defaults to `t3.micro`).
   - `KEY_NAME`: The EC2 key pair name you will use to SSH in.
   - `SUBNET_ID`: The subnet ID where the instance should launch.
   - `SECURITY_GROUP_IDS`: Security group ID(s) controlling inbound/outbound traffic (comment notes space-separated IDs).
   - `INSTANCE_NAME`: Tag value applied to `Name` (defaults to `EC2_demo`).
5. **Run the script**: Make it executable 
```
(chmod +x create_ec2.sh)
```
6. **Run the code**:
```
./create_ec2.sh
```

## How the Script Works Inside

- `set -euo pipefail`: Exits immediately on errors, unset variables, or failed pipelines.
- `check_awscli`: Checks if `aws` is available in `PATH`; returns `1` if missing.
- `install_awscli`: Downloads the AWS CLI v2 Linux x86_64 zip, installs `unzip` via `apt-get`, runs the installer, verifies `aws --version`, and removes `awscliv2.zip` and `./aws`.
- `create_ec2_instance`: Accepts the 6 parameters, runs `aws ec2 run-instances`, fails if no instance ID is returned, and hands off to `wait_for_instance`.
- `wait_for_instance`: Loops every 10 seconds calling `aws ec2 describe-instances` until `State.Name` becomes `running`.
- `main`: Orchestrates the CLI check/install, defines the parameters, calls `create_ec2_instance`, and prints the completion message.

## Things to Double Check Before Running

- **Multiple security groups**: `"$security_group_ids"` is currently passed as one quoted string, which works cleanly for a single group ID—adjust it if you pass multiple IDs.
- **Cleanup safety**: `install_awscli` deletes `./aws` at the end, so avoid running it inside a folder that holds an unrelated `./aws` directory you want to keep.
- **Repo Safety**: Keep real IDs and any credentials out of committed versions of the script.