"""This program prompts the user to enter their name and birth year, calculates their approximate age in the year 2026, and then prints the results to the console.
It demonstrates basic input handling, type conversion, and formatted output in Python.
The program first collects the user's name and birth year as input strings. 
It then converts the birth year from a string to an integer to perform arithmetic calculations. 
The age is calculated by subtracting the birth year from 2026. 
Finally, the program prints the user's name and their approximate age in 2026, formatted with labels for clarity."""

name = input("Enter your name: ")
birth_year_text = input("Enter your birth year: ")

# Convert the birth year input string to an integer
birth_year = int(birth_year_text)
age_in_26 = 2026 - birth_year

print("Name", name, sep=":")
print("Approximate age in 2026", age_in_26, sep=":", end= "years\n")

