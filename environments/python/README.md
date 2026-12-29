
# Mechanistica — Python Environment

*Modeling the Mechanisms of Life*

## 1. Overview

The Mechanistica Python environment provides the computational
tools required for mechanistic modeling, systems biology,
quantitative pharmacology, and scientific data analysis.

Two dependency configurations are available:

- Basic: introductory and intermediate educational modules.
- Advanced: parameter estimation, sensitivity analysis,
  statistical modeling, machine learning, and SBML interoperability.

### Reference environment

- Python: 3.13.15
- Operating system tested: Windows
- Recommended editor: Visual Studio Code
- Interactive computing: JupyterLab

## 2. Prerequisites

Install:

- Python 3.13: https://www.python.org/downloads/
- Visual Studio Code: https://code.visualstudio.com/

Recommended VS Code extensions:

- Python
- Jupyter

## 3. Installation

Open a terminal in the environments/python directory.

### Windows — Command Prompt

Create a virtual environment:

    py -3.13 -m venv .venv

Activate the environment:

    .venv\Scripts\activate

### macOS and Linux

Create a virtual environment:

    python3.13 -m venv .venv

Activate the environment:

    source .venv/bin/activate

The macOS and Linux instructions have not yet been independently
tested by Mechanistica.

### Install basic dependencies

    python -m pip install --upgrade pip
    python -m pip install -r requirements.txt

### Install advanced dependencies (optional)

    python -m pip install -r requirements-advanced.txt

### Check dependency consistency

    python -m pip check

## 4. Basic environment verification

Run:

    python test_environment.py

The verification script implements a simple mechanistic model
of protein synthesis and degradation.

The numerical solution is compared against the analytical solution.

Expected results:

- Steady-state concentration: 10 nM.
- Maximum absolute error below 1e-6 nM.
- Successful numerical verification.
- Overlapping analytical and numerical solution curves.

The parameter values are illustrative and are not intended to
represent a specific biological system.

## 5. Advanced environment verification

After installing the advanced dependencies, run:

    python test_advanced_environment.py

All advanced libraries should be imported successfully.

This test verifies library availability and import compatibility.
It does not constitute comprehensive functional verification
of the individual scientific algorithms.

## 6. Jupyter notebooks

To launch JupyterLab:

    jupyter lab

When using Visual Studio Code, select the Python interpreter
associated with the .venv environment.

For Jupyter notebooks, select the corresponding Python kernel.

## 7. Basic libraries

| Library | Tested version | Application |
|---|---|---|
| NumPy | 2.6.0 | Numerical computing |
| SciPy | 1.18.1 | Numerical integration and optimization |
| Matplotlib | 3.11.2 | Scientific visualization |
| Pandas | 3.1.2 | Data processing |
| SymPy | 1.14.0 | Symbolic mathematics |
| JupyterLab | 4.7.0 | Interactive computing |
| IPykernel | 7.4.0 | Python notebook execution |

## 8. Advanced libraries

| Library | Tested version | Application |
|---|---|---|
| Seaborn | 0.13.2 | Statistical visualization |
| Scikit-learn | 1.10.0 | Machine learning |
| SALib | 1.6.0 | Global sensitivity analysis |
| Lmfit | 1.3.4 | Parameter estimation |
| Statsmodels | 0.15.0 | Statistical modeling |
| Emcee | 3.1.6 | Bayesian inference |
| Python-libSBML | 5.22.0 | SBML interoperability |

## 9. Reproducibility

The following files document the computational environment:

| File | Purpose |
|---|---|
| requirements.txt | Pinned basic dependencies |
| requirements-advanced.txt | Pinned advanced dependencies |
| requirements-lock-windows-py313.txt | Basic Windows environment snapshot |
| requirements-advanced-lock-windows-py313.txt | Advanced Windows environment snapshot |
| test_environment.py | Numerical model verification |
| test_advanced_environment.py | Advanced library import verification |

The environment snapshots record installed package versions,
including indirect dependencies.

For a closer reproduction of the tested Windows environment,
install the appropriate snapshot in a new virtual environment:

    python -m pip install -r requirements-lock-windows-py313.txt

Or, for the advanced environment:

    python -m pip install -r requirements-advanced-lock-windows-py313.txt

These snapshots are platform-specific and do not guarantee
identical behavior across different operating systems.

## 10. Verification record

Reference environment:

- Python: 3.13.15
- Platform: Windows
- Basic numerical verification: PASS
- Advanced library import verification: PASS
- Dependency consistency: PASS
- Maximum absolute numerical error: 1.928e-09 nM
- Acceptance threshold: 1e-06 nM

The basic numerical verification was repeated after installing
the advanced dependencies, with the same reported numerical error.

## 11. Troubleshooting

### Python is not recognized

Verify that Python is installed:

    python --version

On Windows, also try:

    py --list

### A package cannot be imported

Verify that the correct virtual environment is active.

    python -m pip list

### Jupyter uses the wrong Python environment

Select the interpreter or notebook kernel associated with .venv.

### Dependency conflicts

Run:

    python -m pip check

If necessary, create a new virtual environment rather than
modifying unrelated Python installations.

---

# Guia em português

## Sobre o ambiente

O ambiente Python da Mechanistica foi desenvolvido para apoiar
o aprendizado de modelagem mecanística, biologia de sistemas,
farmacologia quantitativa e análise de dados científicos.

Existem duas configurações:

- Básica: módulos introdutórios e intermediários.
- Avançada: calibração, análise de sensibilidade, estatística,
  aprendizado de máquina e interoperabilidade de modelos.

## Instalação no Windows

Abra o CMD na pasta environments/python.

Crie e ative o ambiente virtual:

    py -3.13 -m venv .venv
    .venv\Scripts\activate

Instale as bibliotecas básicas:

    python -m pip install --upgrade pip
    python -m pip install -r requirements.txt

Opcionalmente, instale as bibliotecas avançadas:

    python -m pip install -r requirements-advanced.txt

## Instalação no macOS e Linux

    python3.13 -m venv .venv
    source .venv/bin/activate
    python -m pip install --upgrade pip
    python -m pip install -r requirements.txt

Essas instruções ainda não foram testadas independentemente
pela Mechanistica nesses sistemas operacionais.

## Verificação

Verifique o ambiente básico:

    python test_environment.py

Se instalou as bibliotecas avançadas, execute também:

    python test_advanced_environment.py

Verifique a consistência das dependências:

    python -m pip check

## Notebooks

Para iniciar o JupyterLab:

    jupyter lab

No VS Code, selecione o interpretador Python ou kernel
associado ao ambiente virtual .venv.

## Observações importantes

- Não instale as bibliotecas globalmente sem necessidade.
- Utilize um ambiente virtual dedicado.
- Não compartilhe a pasta .venv pelo GitHub.
- Consulte as dependências específicas de cada módulo.
- As versões documentadas foram testadas no Windows.
- A verificação das bibliotecas avançadas confirma sua
  disponibilidade, não a validação de todos os seus algoritmos.

## Contact | Contato

mechanistica@gmail.com

https://mechanistica.github.io/

---

*Mechanistica — Modeling the Mechanisms of Life*
