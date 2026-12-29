
# Mechanistica — Computational Environments

*Modeling the Mechanisms of Life*

## Overview

Mechanistica teaches mechanistic modeling independently
of any particular computational platform.

Three reference environments are provided:

- [Python](python/README.md)
- [MATLAB](matlab/README.md)
- [SimBiology](simbiology/README.md)

The selection of a computational tool should depend on
the scientific question, modeling approach, available
resources, and learning objectives.

## Platform comparison

| Feature | Python | MATLAB | SimBiology |
|---|---|---|---|
| Free and open-source environment | Yes | No | No |
| ODE-based modeling | Yes | Yes | Yes |
| Reaction-based modeling | Additional libraries | Programmatic | Native |
| Numerical optimization | Yes | Yes | Yes |
| Scientific visualization | Yes | Yes | Yes |
| Interactive notebooks | Yes | Live Scripts | MATLAB Live Scripts |
| PK/PD modeling | Yes | Yes | Native tools |
| QSP modeling | Yes | Yes | Native tools |

Some capabilities require additional libraries or toolboxes.

Python provides an accessible alternative for students
without access to proprietary software.

## Reference environments

| Platform | Tested version |
|---|---|
| Python | 3.13.15 |
| MATLAB | R2025a Update 1 |
| SimBiology | 25.1 (R2025a) |

Operating system tested: Windows 11 Pro.

## Cross-platform verification

All three computational environments were evaluated using
the same mathematical model of protein synthesis and
degradation.

The model is defined by:

$$
\frac{dP}{dt}=k_{\mathrm{syn}}-k_{\mathrm{deg}}P
$$

The analytical solution is:

$$
P(t)=P_0e^{-k_{\mathrm{deg}}t}
+\frac{k_{\mathrm{syn}}}{k_{\mathrm{deg}}}
(1-e^{-k_{\mathrm{deg}}t})
$$

### Model parameters

| Parameter | Value | Unit |
|---|---:|---|
| Synthesis rate | 2.0 | nM/h |
| Degradation rate constant | 0.2 | 1/h |
| Initial concentration | 0.0 | nM |
| Simulation duration | 30 | h |
| Requested output points | 301 | Dimensionless |
| Steady-state concentration | 10.0 | nM |

All parameter values are illustrative.

### Numerical settings

| Setting | Value |
|---|---|
| Relative tolerance | 1e-9 |
| Absolute tolerance | 1e-12 |
| Maximum accepted absolute error | 1e-6 nM |

### Verification results

Verification date: December 28, 2026.

| Platform | Solver | Maximum absolute error (nM) | Status |
|---|---|---:|---|
| Python | RK45 | 1.928e-09 | PASS |
| MATLAB | ode45 | 1.176e-09 | PASS |
| SimBiology | SUNDIALS | 3.492e-08 | PASS |

All platforms satisfied the predefined numerical
acceptance criterion.

Differences in numerical error are expected because
the platforms use different numerical implementations
and integration algorithms.

This test does not constitute a comparative solver
performance benchmark.

## Educational significance

The same biological mechanism can be represented
through different computational implementations.

The scientific question, biological assumptions,
mathematical formulation, and interpretation remain
the central components of mechanistic modeling.

Software is a tool for scientific investigation.

## Limitations

The verification presented here evaluates a simple
deterministic ODE model.

It does not establish:

- Compatibility with every software release.
- Compatibility with every operating system.
- Performance for large or stiff biological models.
- Correctness of all optimization algorithms.
- Correctness of all statistical algorithms.
- Biological or clinical predictive validity.

Additional verification will be performed as more
complex educational models are developed.

## Installation guides

- [Python installation and verification](python/README.md)
- [MATLAB installation and verification](matlab/README.md)
- [SimBiology installation and verification](simbiology/README.md)

---

# Guia em português

## Ambientes computacionais

A Mechanistica ensina modelagem mecanística de maneira
independente de uma ferramenta computacional específica.

Utilizaremos três plataformas:

- Python: alternativa gratuita e de código aberto.
- MATLAB: modelagem matemática e análise computacional.
- SimBiology: modelagem baseada em reações biológicas,
  PK/PD e QSP.

## Verificação computacional

As três plataformas foram verificadas utilizando o mesmo
modelo de síntese e degradação proteica.

Todas reproduziram a solução analítica dentro do
critério de aceitação estabelecido.

Os resultados demonstram a consistência numérica das
implementações para este exemplo específico.

## Qual plataforma escolher?

Estudantes sem acesso ao MATLAB podem utilizar Python.

Os módulos de MATLAB e SimBiology apresentam abordagens
complementares para a construção e análise de modelos.

O objetivo principal é desenvolver o raciocínio científico,
biológico e matemático necessário à modelagem mecanística.

## Guias de instalação

- [Python](python/README.md)
- [MATLAB](matlab/README.md)
- [SimBiology](simbiology/README.md)

## Contact | Contato

mechanistica@gmail.com

https://mechanistica.github.io/

---

*Mechanistica — Modeling the Mechanisms of Life*
