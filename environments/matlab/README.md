
# Mechanistica — MATLAB Environment

*Modeling the Mechanisms of Life*

## Overview

MATLAB is used throughout the Mechanistica curriculum for
mathematical modeling, numerical integration, scientific
visualization, parameter estimation, and computational analysis.

## Reference environment

- MATLAB: R2025a Update 1
- Version: 25.1.0.2973910
- Operating system: Windows 11 Pro
- Architecture: win64

Other MATLAB releases may be compatible but have not yet
been independently tested by Mechanistica.

## Installation

MATLAB is proprietary software distributed by MathWorks.

Official website:

https://www.mathworks.com/products/matlab.html

Students should obtain access through their institution
or an appropriate individual license.

## Required and optional toolboxes

The introductory MATLAB exercises require only base MATLAB.

Additional toolboxes may be required for advanced modules.

| Toolbox | Reference version | Application |
|---|---|---|
| Optimization Toolbox | 25.1 | Parameter estimation |
| Global Optimization Toolbox | 25.1 | Global optimization |
| Statistics and Machine Learning Toolbox | 25.1 | Statistical analysis and machine learning |
| Parallel Computing Toolbox | 25.1 | Parallel simulations |
| Symbolic Math Toolbox | 25.1 | Symbolic mathematics |
| SimBiology | 25.1 | Reaction-based modeling, PK/PD and QSP |

Individual lessons will specify their required toolboxes.

The presence of these toolboxes has been confirmed in the
reference environment, but their individual algorithms have
not yet been comprehensively tested.

## Environment verification

Open MATLAB and navigate to the environments/matlab directory.

Run:

    test_environment

The verification script implements a simple mechanistic
model of protein synthesis and degradation.

The numerical solution obtained with ode45 is compared
against the analytical solution.

No additional toolboxes are required for this test.

## Verification record

| Property | Result |
|---|---|
| Solver | ode45 |
| Relative tolerance | 1e-9 |
| Absolute tolerance | 1e-12 |
| Steady-state concentration | 10 nM |
| Maximum absolute error | 1.176e-09 nM |
| Acceptance threshold | 1e-06 nM |
| Verification status | PASS |

The model parameters are illustrative and do not represent
a specific biological system.

## Reproducibility

Each computational project should document:

- MATLAB release.
- Required toolboxes.
- Model equations and parameters.
- Solver and numerical settings.
- Simulation conditions.
- Execution instructions.
- Expected outputs.

---

# Guia em português

## Sobre o ambiente

O MATLAB será utilizado para modelagem matemática,
resolução de equações diferenciais, visualização científica,
estimação de parâmetros e análise computacional.

A versão inicial de referência da Mechanistica é
MATLAB R2025a Update 1.

## Instalação

O MATLAB é um software proprietário da MathWorks.

Verifique se sua instituição oferece uma licença acadêmica.

https://www.mathworks.com/products/matlab.html

Os exercícios introdutórios não exigem toolboxes adicionais.

As dependências específicas serão informadas em cada módulo.

## Verificação

Abra o MATLAB, navegue até a pasta environments/matlab
e execute:

    test_environment

O teste compara a solução numérica de um modelo simples
de síntese e degradação proteica com sua solução analítica.

Resultados esperados:

- Estado estacionário de 10 nM.
- Erro absoluto máximo inferior a 1e-6 nM.
- Mensagem de verificação bem-sucedida.
- Sobreposição das soluções numérica e analítica.

Outras versões do MATLAB podem funcionar, mas ainda
não foram verificadas pela Mechanistica.

## Contact | Contato

mechanistica@gmail.com

https://mechanistica.github.io/

---

*Mechanistica — Modeling the Mechanisms of Life*
