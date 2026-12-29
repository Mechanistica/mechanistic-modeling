
"""
Mechanistica — Advanced Python Environment Verification

Purpose:
Verify availability and import compatibility of advanced
scientific computing libraries.
"""

import sys
import importlib
from importlib.metadata import version

packages = {
    "seaborn": "seaborn",
    "scikit-learn": "sklearn",
    "SALib": "SALib",
    "lmfit": "lmfit",
    "statsmodels": "statsmodels",
    "emcee": "emcee",
    "python-libsbml": "libsbml",
}

print("\nMechanistica — Advanced Environment Verification")
print("=" * 60)
print(f"Python: {sys.version.split()[0]}\n")

failed = []

for package, module in packages.items():
    try:
        importlib.import_module(module)
        print(f"PASS | {package}: {version(package)}")

    except Exception as error:
        print(f"FAIL | {package}: {error}")
        failed.append(package)

print("-" * 60)

if failed:
    raise RuntimeError(
        f"Verification failed for: {', '.join(failed)}"
    )

print("PASS: All advanced libraries imported successfully.")
