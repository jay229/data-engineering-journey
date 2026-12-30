""" This program demonstrates the difference between comments and docstrings in Python. 
Comments are used to explain the code and are ignored by the interpreter, while docstrings provide documentation for functions, classes, and modules. 
In this example, we define a function `greet` that takes a name as input and returns a greeting message. 
The function includes a docstring that describes its purpose, parameters, and return value. 
Additionally, we use comments within the function to explain specific lines of code.
When you run this program, it will print a greeting message for the provided name and display the"""

def greet(name):
    """
    This function takes a name as input and prints a greeting message.
    
    Parameters:
    name (str): The name of the person to greet.
    
    Returns:
    Message (str): A greeting message addressed to the provided name.
    """
    clean_name = name.strip()  # Remove leading and trailing whitespace
    return f"Hello, {clean_name}!"  # Return the greeting message


print(greet(" Mritunjay "))  # Example usage of the greet function
print(greet.__doc__)