
.PHONY: all

all:
	echo "# Guessing Game - Bash, Make and GitHub" > README.md
	echo "" >> README.md
	echo "## Project Information" >> README.md
	echo "" >> README.md
	echo "Date and time: $$(date)" >> README.md
	echo "" >> README.md
	echo "Number of lines: $$(wc -l < guessinggame.sh)" >> README.md
	echo "" >> README.md
	echo "## Description" >> README.md
	echo "A Bash guessing game that counts files in the current directory." >> README.md
