# Zenity User Management – RHEL 10

A Bash-based GUI automation script for managing Linux users and groups on Red Hat Enterprise Linux 10 (RHEL 10).

## Project Overview

This project automates Linux user creation through a graphical interface using Zenity.

Instead of manually executing multiple Linux commands, users can enter account details through GUI dialogs, and the script handles the user and group creation process.

## Features

- GUI-based input using Zenity.
- Automatic group existence verification.
- Creates a group if it doesn't already exist.
- Creates Linux users with custom UIDs.
- Configures custom home directories.
- Assigns `/bin/bash` as the default shell.
- Sets user passwords using `chpasswd`.
- Basic input validation and error handling.
- Sudo authentication support.

## Requirements

- Red Hat Enterprise Linux 10.
- Bash.
- Zenity.
- sudo privileges.
- A graphical desktop environment.

## Installation

Install Zenity:

```bash
sudo dnf install zenity -y
```

Clone the repository:

```bash
git clone https://github.com/komalstack/zenity-user-management.git
```

Navigate into the project directory:

```bash
cd zenity-user-management
```

Make the script executable:

```bash
chmod +x create_user.sh
```

## Usage

Execute the script:

```bash
./create_user.sh
```

The GUI will prompt for:

1. Username
2. Password
3. Group name
4. UID
5. Home directory

The script checks whether the specified group exists. If it doesn't, it creates the group before creating the user.

## Verification

Verify the newly created user:

```bash
id username
```

Verify the group:

```bash
getent group groupname
```

Verify the home directory:

```bash
ls -ld /home/username
```

## Learning Outcomes

This project demonstrates practical Linux administration concepts:

- Bash scripting and functions.
- Linux user and group management.
- Linux permissions and sudo.
- Process exit codes and conditional statements.
- GUI automation using Zenity.
- Basic Linux troubleshooting.

## Platform

Tested on: Red Hat Enterprise Linux 10

## Disclaimer

This is a learning project. Review and test the script in a non-production environment before using it for actual account management.
