"""This program checks and prints various details about the Python environment, including the path to the Python executable, the list of directories in the Python path, the version of Python being used, and detailed version information. This can be useful for debugging and ensuring that the correct Python environment is being used for development and execution of Python scripts."""

import sys

print("Python executable path:", sys.executable) # Print only the executable name
print("Python path:", sys.path)
print("Python version:", sys.version)
print("Python version info:", sys.version_info)