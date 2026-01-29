#!/bin/bash

FILE="todo.txt"
touch "$FILE"
clear


display_options_menu() {
    echo ""
    echo "TO DO LIST"
    echo "1. Show tasks"
    echo "2. Add task"
    echo "3. Delete task"
    echo "4. Edit task"
    echo "5. Exit"
}

show_tasks() {
    cat "$FILE"
}

add_task() {
    read -p "Enter your new task: " task
    echo "- $task" >> "$FILE"
}

delete_task() {
    echo "Your tasks:"
    nl "$FILE"

    read -p "Which task number? " num
    read -p "Did you finish this task? (yes/no): " answer

    if [ "$answer" = "yes" ]; then
        sed "${num}d" "$FILE" > temp.txt
        mv temp.txt "$FILE"
        echo "Good job. Task deleted."
    else
        echo "Never give up."
        read -p "Delete it anyway? (yes/no): " confirm

        if [ "$confirm" = "yes" ]; then
            sed "${num}d" "$FILE" > temp.txt
            mv temp.txt "$FILE"
            echo "Task deleted."
        else
            echo "Task kept."
        fi
    fi
}

edit_task() {
    echo "Your tasks:"
    nl "$FILE"

    read -p "Which task number do you want to edit? " num
    read -p "Enter the new task text: " newtask

    sed "${num}s/.*/- $newtask/" "$FILE" > temp.txt
    mv temp.txt "$FILE"

    echo "Task updated."
}


while true
do
    display_options_menu
    read -p "Select option: " choice

    case $choice in
        1)
            show_tasks
            ;;
        2)
            add_task
            ;;
        3)
            delete_task
            ;;
        4)
            edit_task
            ;;
        5)
            break
            ;;
        *)
            echo "Invalid option"
            ;;
    esac
done
