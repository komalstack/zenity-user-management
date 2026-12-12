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
<img width="966" height="606" alt="Screenshot 2026-12-12 153256" src="https://github.com/user-attachments/assets/fe508245-e9a0-4373-9f3e-25ce2cc83317" />

2. Password
   <img width="977" height="641" alt="Screenshot 2026-12-12 153306" src="https://github.com/user-attachments/assets/6f1cff83-9ab8-4791-936f-605f21d0756e" />

3. Group name
   <img width="976" height="627" alt="Screenshot 2026-12-12 153320" src="https://github.com/user-attachments/assets/b096fd3a-484a-4585-be23-d67f5fd15a4e" />

4. UID
   <img width="968" height="605" alt="Screenshot 2026-12-12 153331" src="https://github.com/user-attachments/assets/6f9a6d80-8256-48b0-af9d-6d70e3883900" />

5. Home directory
<img width="970" height="582" alt="Screenshot 2026-12-12 153344" src="https://github.com/user-attachments/assets/02648aff-6664-49bb-9859-1da5cc599a3c" />

The script checks whether the specified group exists. If it doesn't, it creates the group before creating the user.

## Verification

Verify the newly created user:

```bash
id username
```
<img width="845" height="112" alt="Screenshot 2026-12-12 153421" src="https://github.com/user-attachments/assets/217042a0-f872-44fc-942d-75179fd83e9b" />

Verify the group:

```bash
getent group groupname
```

Verify the home directory:

```bash
ls -ld /home/username
```
<img width="963" height="472" alt="Screenshot 2026-12-12 153450" src="https://github.com/user-attachments/assets/9158db01-6182-4327-8321-3eb88c32271e" />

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
