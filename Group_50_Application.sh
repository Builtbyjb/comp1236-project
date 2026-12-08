
is_even() {
   local num=$1
   if [ $((num % 2)) -eq 0 ]; then
       # 0 = true
       return 0
   else
       # 1 = false
       return 1
   fi
}

hexagonal_numbers() {
    # Task 1: Hexagonal Numbers are those denumerating a collection of objects which can be arranged in the form of a regular hexagon.
    echo " "
    echo "Specify range"

    read -p 'Start: ' start
    read -p 'End: ' end

    echo " "

    local count_odd=0
    local count_even=0
    local sum_odd=0
    local sum_even=0

    for i in $(seq $start $end); do
        local hex=$((i*(((4*i)-2)/2)))

        is_even $hex
        local even=$?

        if [ $even -eq 0 ]; then
            ((count_even+=1))
            ((sum_even+=hex))
            echo "Even: $hex"
        else
            ((count_odd+=1))
            ((sum_odd+=hex))
            echo "Odd: $hex"
        fi
    done

    echo " "
    echo "Total number of odd hexagonal numbers: $count_odd"
    echo "Total number of even hexagonal numbers: $count_even"
    echo "Sum of all odd hexagonal numbers: $sum_odd"
    echo "Sum of all even hexagonal numbers: $sum_even"
}

square_numbers() {
    echo "Calculating square numbers"
}

quadratic_sequence() {
    echo "Calculating quadratic sequence"
}

display_task_choices() {
    echo " "
    echo "Usage: "
    echo "  Task choices (Input a letter to choose a task)"
    echo "  H, h    - Calculate hexagonal numbers"
    echo "  S, s    - Calculate square numbers"
    echo "  Q, q    - Calculate quadratic sequences"
    echo " "
    echo "  exit    - Quit the application"
    echo "  press CTRL + C to exit"
    echo " "
}

# Checks if the users task input is a valid task
validate_task() {
    local TASK_CHOICES=("H" "h" "S" "s" "Q" "q")
    local task=$1

    for i in "${TASK_CHOICES[@]}"; do
        if [ "$task" = "$i" ]; then
            # 0 = true
            return 0
        fi
    done

    # 1 = false
    return 1
}

TASK=""
get_task_choice() {
    display_task_choices

    while true; do
        read -p 'Task: ' task

        if [ "$task" = "exit" ]; then
            exit 0
        fi

        validate_task $task
        local is_valid=$?

        if [ $is_valid -eq 1 ]; then
            echo " "
            echo "Invalid Choice"
            display_task_choices
            continue
        fi

        TASK="$task"
        return 0
    done
}

verify() {
    local max_attempts=3
    local password="k99"
    local password_attempts=0

    while [ $max_attempts -ge $password_attempts ]; do
        read -p 'Enter Password: ' pswd
        ((password_attempts+=1))

        if [ "$pswd" = "$password" ]; then
            # 0 = true
            return 0
        else
            if [ $password_attempts -eq 2 ]; then
                echo "You have only one attempt left"
                continue
            elif [ $password_attempts -eq 3 ]; then
                echo "You are out of attempts"
                # 1 = false
                return 1
            fi
        fi
    done
}

main() {
    verify
    local is_verified=$?
    if [ $is_verified -eq 1 ]; then
        echo "User verification failed"
        exit 0
    fi

    while true; do
         get_task_choice
         # echo $TASK

        if [ "$TASK" = "H" ] || [ "$TASK" = "h" ]; then
            echo " "
            echo "Hexagonal Numbers"
            hexagonal_numbers
        elif [ "$TASK" = "S" ] || [ "$TASK" = "s" ]; then
            echo " "
            echo "Square Numbers"
            square_numbers
        elif [ "$TASK" = "Q" ] || [ "$TASK" = "q" ]; then
            echo " "
            echo "Quadratic Sequence"
            quadratic_sequence
        fi

        echo " "
        read -p 'Would you like to continue with another task? Y/N: ' continue_task
        if [ "$continue_task" = "Y" ] || [ "$continue_task" = "y" ]; then
            echo " "
            echo "Select another task"
            continue
        elif [ "$continue_task" = "N" ] || [ "$continue_task" = "n" ]; then
            exit 0
        else
            echo "Invalid response"
            exit 1
        fi
    done
}

main
