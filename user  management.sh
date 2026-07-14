#!/bin/bash

add_user()
{
    echo
    echo "Enter username:"
    read username

    if id "$username" >/dev/null 2>&1
    then
        echo "User already exists!!"
    else
        sudo useradd -m "$username"
        sudo passwd "$username"
        echo "User added successfully."
    fi
}

delete_user()
{
    echo
    echo "Enter username:"
    read username

    if id "$username" >/dev/null 2>&1
    then
        echo "Are you sure you want to delete this user? (Y/N)"
        read answer

        if [ "$answer" = "Y" ] || [ "$answer" = "y" ]
        then
            sudo deluser "$username"
            echo "User deleted successfully."
        else
            echo "Delete operation cancelled."
        fi
    else
        echo "User doesn't exist!!"
    fi
}

list_users()
{
    echo
    echo "========== Users List =========="
    cut -d: -f1 /etc/passwd | column
}

reset_password()
{
    echo
    echo "Enter username:"
    read username

    if id "$username" >/dev/null 2>&1
    then
        sudo passwd "$username"
        echo "Password changed successfully."
    else
        echo "User doesn't exist!!"
    fi
}

check_user()
{
    echo
    echo "Enter username:"
    read username

    if id "$username" >/dev/null 2>&1
    then
        echo "User Exists."
    else
        echo "User Doesn't Exist."
    fi
}

user_information()
{
    echo
    echo "Enter username:"
    read username

    if id "$username" >/dev/null 2>&1
    then
        id "$username"
    else
        echo "User doesn't exist!!"
    fi
}

lock_user()
{
    echo
    echo "Enter username:"
    read username

    if id "$username" >/dev/null 2>&1
    then
        sudo passwd -l "$username"
        echo "User Locked Successfully."
    else
        echo "User doesn't exist!!"
    fi
}

unlock_user()
{
    echo
    echo "Enter username:"
    read username

    if id "$username" >/dev/null 2>&1
    then
        sudo passwd -u "$username"
        echo "User Unlocked Successfully."
    else
        echo "User doesn't exist!!"
    fi
}

count_users()
{
    echo
    echo "Total Number of Users:"
    cut -d: -f1 /etc/passwd | wc -l
}

search_user()
{
    echo
    echo "Enter username:"
    read username

    grep "^$username:" /etc/passwd

    if [ $? -eq 0 ]
    then
        echo "User Found."
    else
        echo "User Not Found."
    fi
}

current_user()
{
    echo
    echo "Current Logged-in User:"
    whoami
}

date_time()
{
    echo
    echo "Current Date and Time:"
    date
}

while true
do
    echo
    echo "======================================="
    echo "       Linux User Management System"
    echo "======================================="
    echo "1  -> Add User"
    echo "2  -> Delete User"
    echo "3  -> List Users"
    echo "4  -> Reset Password"
    echo "5  -> Check User"
    echo "6  -> User Information"
    echo "7  -> Lock User"
    echo "8  -> Unlock User"
    echo "9  -> Count Users"
    echo "10 -> Search User"
    echo "11 -> Current User"
    echo "12 -> Date & Time"
    echo "13 -> Exit"
    echo "======================================="

    echo
    echo "Enter the number of your choice:"
    read cmd

    case $cmd in
        1)
            add_user
            ;;
        2)
            delete_user
            ;;
        3)
            list_users
            ;;
        4)
            reset_password
            ;;
        5)
            check_user
            ;;
        6)
            user_information
            ;;
        7)
            lock_user
            ;;
        8)
            unlock_user
            ;;
        9)
            count_users
            ;;
        10)
            search_user
            ;;
        11)
            current_user
            ;;
        12)
            date_time
            ;;
        13)
            echo
            echo "Thank You!"
            exit
            ;;
        *)
            echo
            echo "Wrong Choice!!"
            ;;
    esac

    echo
    echo "Do you want to perform another operation? (Y/N)"
    read choice

    if [ "$choice" = "N" ] || [ "$choice" = "n" ]
    then
        echo
        echo "Thank You!"
        exit
    fi

done
