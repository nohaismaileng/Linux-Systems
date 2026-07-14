#!/bin/bash

filename="tasks.txt"

add_task() {
    num_lines=$(wc -l < "$filename")

    if [ "$num_lines" -eq 0 ]; then
        echo "Description | Status" >> "$filename"
    fi

    echo "Please Enter the Description of the task (30 characters max):"
    read desc

    length=${#desc}

    if [ "$length" -le 30 ]; then
        echo "$desc | Not_Completed" >> "$filename"
        echo "Task Added Successfully."
    else
        echo "Long Description!!"
    fi
}

view_task() {
    num_lines=$(wc -l < "$filename")

    if [ "$num_lines" -eq 0 ]; then
        echo "File is Empty!! Please add a task first."
        return
    fi

    awk -F'|' '{printf "%-5s %-30s %-20s\n", NR, $1, $2}' "$filename"
}

mark_task() {
    num_lines=$(wc -l < "$filename")

    if [ "$num_lines" -eq 0 ]; then
        echo "File is Empty!! Please add a task first."
        return
    fi

    view_task

    echo "Enter task number to mark as completed:"
    read num

    if [ "$num" -gt 1 ] && [ "$num" -le "$num_lines" ]; then
        awk -F'|' -v r="$num" 'BEGIN{OFS=FS} NR==r{$2=" Completed"}1' "$filename" > temp
        mv temp "$filename"
        echo "Task Updated."
    else
        echo "Wrong line number!!"
    fi
}

delete_task() {
    num_lines=$(wc -l < "$filename")

    if [ "$num_lines" -eq 0 ]; then
        echo "File is Empty!! Please add a task first."
        return
    fi

    view_task

    echo "Enter task number to delete (A = delete all):"
    read num

    if [ "$num" = "A" ]; then
        truncate -s 0 "$filename"
        echo "All tasks deleted."
    elif [ "$num" -gt 1 ] && [ "$num" -le "$num_lines" ]; then
        sed -i "${num}d" "$filename"
        echo "Task Deleted."
    else
        echo "Wrong line number!!"
    fi
}

touch "$filename"

tries=3

while [ $tries -gt 0 ]
do
    echo
    echo "========== Task Manager =========="
    echo "A - Add Task"
    echo "V - View Tasks"
    echo "M - Mark Task Completed"
    echo "D - Delete Task"
    echo "E - Exit"
    echo "=================================="

    read -p "Enter your choice: " cmd

    if [ "$cmd" != "A" ] && [ "$cmd" != "V" ] && [ "$cmd" != "M" ] && [ "$cmd" != "D" ] && [ "$cmd" != "E" ]; then
        tries=$((tries-1))
        echo "Wrong command! Tries left: $tries"
        continue
    fi

    tries=3

    case "$cmd" in
        A)
            add_task
            ;;
        V)
            view_task
            ;;
        M)
            mark_task
            ;;
        D)
            delete_task
            ;;
        E)
            echo "Goodbye!"
            exit 0
            ;;
    esac
done

echo "Too many invalid attempts."
