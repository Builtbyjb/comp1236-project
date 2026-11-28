import sys

def hexagonal_numbers():
    print("Calculating hexagonal numbers")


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
            Q, q    - Calcuate qudratic sequences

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
