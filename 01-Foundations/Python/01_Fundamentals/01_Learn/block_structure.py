
"""This program demonstrates the use of block structures in Python, specifically focusing on indentation and conditional statements. 
    In Python, indentation is used to define blocks of code, which is crucial for the correct execution of control flow statements such as `if`, `for`, and `while`. 
    This example checks the value of a temperature variable and prints messages based on whether the temperature exceeds a certain threshold. Proper indentation ensures that the code executes as intended, while incorrect indentation can lead to syntax errors or unexpected behavior."""
temperature=38

if temperature > 35:
    print("High temperature alert.")
    print("Stay hydrated.")
print("Temperature check complete.")


# Broken code snippet with indentation error

if temperature > 35:
    print("High temperature alert.")
    print("Stay hydrated.")
 print("Temperature check complete.")