
"""
Mechanistica — Python Environment Verification

Model: Protein synthesis and degradation
Purpose: Verify numerical integration against an analytical solution.

All parameter values are illustrative.
"""

import sys
from importlib.metadata import version

import numpy as np
import matplotlib.pyplot as plt
from scipy.integrate import solve_ivp

# --------------------------------------------------
# 1. Environment information
# --------------------------------------------------

print("\nMechanistica — Environment Verification")
print("=" * 50)
print(f"Python: {sys.version.split()[0]}")

packages = [
    "numpy",
    "scipy",
    "matplotlib",
    "pandas",
    "sympy",
    "jupyterlab",
    "ipykernel",
]

for package in packages:
    print(f"{package}: {version(package)}")

# --------------------------------------------------
# 2. Model parameters
# --------------------------------------------------

k_syn = 2.0   # nM/h
k_deg = 0.2   # 1/h
P0 = 0.0      # nM

t = np.linspace(0, 30, 301)  # h

# --------------------------------------------------
# 3. Mathematical model
# --------------------------------------------------

def model(t, y):
    P = y[0]
    dPdt = k_syn - k_deg * P
    return [dPdt]

# --------------------------------------------------
# 4. Numerical solution
# --------------------------------------------------

sol = solve_ivp(
    model,
    (t[0], t[-1]),
    [P0],
    t_eval=t,
    method="RK45",
    rtol=1e-9,
    atol=1e-12,
)

if not sol.success:
    raise RuntimeError(sol.message)

P_numerical = sol.y[0]

# --------------------------------------------------
# 5. Analytical solution
# --------------------------------------------------

P_ss = k_syn / k_deg

P_analytical = (
    P0 * np.exp(-k_deg * t)
    + P_ss * (1 - np.exp(-k_deg * t))
)

# --------------------------------------------------
# 6. Verification
# --------------------------------------------------

max_error = np.max(
    np.abs(P_numerical - P_analytical)
)

print("\nModel verification")
print("-" * 50)
print(f"Steady state: {P_ss:.2f} nM")
print(f"Maximum absolute error: {max_error:.3e} nM")

assert np.all(np.isfinite(P_numerical))
assert np.all(P_numerical >= -1e-12)
assert max_error < 1e-6

print("\nPASS: Numerical solution verified.")

# --------------------------------------------------
# 7. Visualization
# --------------------------------------------------

plt.figure(figsize=(8, 5))

plt.plot(
    t,
    P_numerical,
    linewidth=2,
    label="Numerical solution",
)

plt.plot(
    t,
    P_analytical,
    "--",
    label="Analytical solution",
)

plt.axhline(
    P_ss,
    linestyle=":",
    color="gray",
    label="Steady state",
)

plt.xlabel("Time (h)")
plt.ylabel("Protein concentration (nM)")
plt.title("Mechanistica — Environment Verification")
plt.legend()
plt.tight_layout()
plt.show()
