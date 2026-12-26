# Safer File Deletion in Bash with rmi

In Linux/WSL, rm -r deletes files permanently with no Recycle Bin. A tiny typo like putting an accidental space before * (rm -r task * instead of rm -r task*) will wipe out everything in the current directory.

Instead of overriding rm itself, add a separate interactive alias called *rmi* (rm -ri) to your ~/.bashrc to get a confirmation prompt everytime before deleting files and folders.

## Why a separate alias (rmi) instead of alias rm='rm -i'?
- If you override rm, you may build muscle memory assuming rm is always safe which can make you regret on a remote server where that alias doesn't exist.
- Keeping rm untouched and using rmi when cleaning up folders builds safer habits.

## How to Set It Up

1. *Add the alias to ~/.bashrc*:
   ```bash
   echo "alias rmi='rm -ri'" >> ~/.bashrc
2. Reload ~/.bashrc to take effect immediately:
    ```bash
    source ~/.bashrc
3. Verify it:
    ```bash
    alias rmi
    # Expected Output: alias rmi='rm -ri'
4. Finally test on dump file/folder:
    ```bash
    touch testfile.txt
    rmi testfile.txt
5. Confirmation before deleting:
    ```bash
    Enter n for keep the file.
    Enter y for Delete the file.