
#!/bin/bash

# Function to display an error message and exit
display_error() {
    zenity --error --text="$1" --title="Error"
    exit 1
}

# Function to create user
create_user() {

    # Get username
    username=$(zenity --entry --text="Enter Username:" --title="Create User") || exit 0
    [[ -z "$username" ]] && display_error "Username cannot be empty."

    # Get password
    password=$(zenity --password --text="Enter Password:" --title="Create User") || exit 0
    [[ -z "$password" ]] && display_error "Password cannot be empty."

    # Get group
    group=$(zenity --entry --text="Enter Group:" --title="Create User") || exit 0
    [[ -z "$group" ]] && display_error "Group cannot be empty."

    # Get UID
    uid=$(zenity --entry --text="Enter UID:" --title="Create User") || exit 0
    [[ "$uid" =~ ^[0-9]+$ ]] || display_error "UID must be numeric."

    # Get home directory
    home_directory=$(zenity --entry --text="Enter Home Directory:" --title="Create User") || exit 0
    [[ -z "$home_directory" ]] && display_error "Home directory cannot be empty."

    [[ "$home_directory" == /* ]] || display_error "Enter an absolute home directory path."

    # Authenticate sudo
    sudo -v || display_error "Sudo authentication failed."

    # Check if group exists; create it if it doesn't
    if getent group "$group" > /dev/null 2>&1; then
        zenity --info --text="Group $group already exists."
    else
        if sudo groupadd "$group"; then
            zenity --info --text="Group $group created successfully!"
        else
            display_error "Failed to create group $group."
        fi
    fi

    # Create user
    if sudo useradd -m -g "$group" -u "$uid" \
        -d "$home_directory" -s /bin/bash "$username"; then

        # Set password
        if printf '%s:%s\n' "$username" "$password" | sudo chpasswd; then
            unset password
            zenity --info --text="User $username created successfully!" --title="Success"
        else
            unset password
            display_error "User created, but password setting failed."
        fi

    else
        display_error "User creation failed. Check UID, username, group and system logs."
    fi
}

# Execute function
create_user
