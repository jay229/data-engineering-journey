"""This program demonstrates the use of line continuation in Python. 
It shows how to split long lines of code into multiple lines for better readability, using both implicit and explicit continuation methods.
In Python, implicit line continuation can be achieved by using parentheses, brackets, or braces, allowing"""


# Preferred: Implicit continuation inside parentheses
total_revenue = (
    12000
    + 18500
    + 9500
)

# Avoid unless necessary: Explicit continuation with backslash
total_cost = 5000 + \
             3200 + \
             1800

print("Profit:", total_revenue - total_cost)