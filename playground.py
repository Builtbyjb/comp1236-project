import sys


def isEven(num: int) -> bool:
    return (num % 2) == 0

def hexagonal_numbers() -> None:
    """
    Hexagonal Numbers are those denumerating a collection of objects which can be arranged in the form of a regular hexagon.
    """

    print(" ")
    print("Specify range")
    start = int(input("Start: "))
    end = int(input("End: "))
    print(" ")

    count_odd = 0
    count_even = 0
    sum_odd = 0
    sum_even = 0

    for n in range(start, end+1):
        hex = int(n * (((4*n) - 2) / 2))
        if isEven(hex):
            count_even+=1
            sum_even += hex
            print("Even: ", hex)
        else:
            count_odd+=1
            sum_odd += hex
            print("Odd: ", hex)

    print(" ")
    print("Total number of odd hexagonal numbers: ", count_odd)
    print("Total number of even hexagonal numbers: ", count_even)
    print("Sum of all odd hexagonal numbers: ", sum_odd)
    print("Sum of all even hexagonal numbers: ", sum_even)


def square_numbers():
    print("Calculating square numbers")


def quadratic_sequence():
    print("Calculating quadratic sequence")


def display_task_choices():
    print(
        """

        Usage:
            Task choices (Input a letter to choose a task)
            H, h    - Calculate hexagonal numbers
            S, s    - Calculate square numbers
            Q, q    - Calculate quadratic sequences

            exit    - Quit the application

        press CTRL + C to exit

        """
    )

def get_task_choice() -> str:
    TASK_CHOICES = ["h", "s", "q"]

    display_task_choices()
    while True:
        task = input("Task: ")

        if task == 'exit':
            sys.exit(0)

        if TASK_CHOICES.__contains__(task.lower()) is False:
            print("Invalid Choice")
            display_task_choices()
            continue

        return task


def verify() -> bool:
    MAX_ATTEMPTS = 3
    PASSWORD = 'k99'

    password_attempts = 0

    while MAX_ATTEMPTS >= password_attempts:
        password = input("Enter Password: ")
        password_attempts += 1

        if password == PASSWORD:
            return True
        else:
            if password_attempts == 2:
                print("You have only one attempt left")
                continue
            elif password_attempts == 3:
                print("You are out of attempts")
                return False


def main():
    if verify() is False:
        print("User verification failed")
        sys.exit(0)

    task = get_task_choice()

    match task.lower():
        case "h":
            hexagonal_numbers()
        case "s":
            square_numbers()
        case "q":
            quadratic_sequence()


if __name__ == "__main__":
    main()
