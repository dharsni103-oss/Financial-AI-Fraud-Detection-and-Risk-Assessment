import sys
import subprocess
print("Installing Required Libraries...")
subprocess.check_call([
    sys.executable,
    "-m",
    "pip",
    "install",
    "pandas",
    "numpy",
    "matplotlib",
    "seaborn",
    "scikit-learn",
    "openpyxl"
])
print("Installation Completed!")

