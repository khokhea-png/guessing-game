
#!/bin/bash

# Function to count files in the current directory
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Get the correct number of files
correct_answer=$(count_files)

# Welcome message
echo "Welcome to the Guessing Game!"
echo "Try to guess the number of files in the current directory."

# Initialize the loop
guess=0

# Continue until the correct answer is found
while true
do
    echo ""
    read -p "How many files are there? " guess

    # Check if the input is a number
    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid number."
    elif [ "$guess" -lt "$correct_answer" ]
    then
        echo "Your guess is too low. Try again!"
    elif [ "$guess" -gt "$correct_answer" ]
    then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! You guessed the correct number!"
        echo "Thank you for playing!"
        break
    fi
done
