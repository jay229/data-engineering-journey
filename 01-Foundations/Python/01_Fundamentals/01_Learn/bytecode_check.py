"""This program demonstrates how to inspect the bytecode of a simple Python function using the `dis` module. The `dis` module provides functions to analyze and disassemble Python bytecode, allowing developers to understand how Python code is executed at a lower level.
In this example, we define a simple function `add` that takes two arguments and returns their sum. We then use the `dis.dis()` function to disassemble the bytecode of the `add` function and print it to the console. This can be useful for debugging, optimization, and gaining insights into how Python executes code."""

import dis


def add(x, y):
    return x + y

print(dis.dis(add))