
# Mechanistica — SimBiology Environment

*Modeling the Mechanisms of Life*

## Overview

SimBiology is used in the Mechanistica curriculum for
reaction-based mechanistic modeling, systems biology,
pharmacokinetics, pharmacodynamics, and quantitative
systems pharmacology.

Models are constructed using biological compartments,
species, parameters, reactions, rules, and dosing events.

## Reference environment

- MATLAB: R2025a Update 1
- SimBiology: 25.1 (R2025a)
- Operating system: Windows 11 Pro
- Architecture: win64

Other releases may be compatible but have not yet
been independently tested by Mechanistica.

## Installation

SimBiology is a proprietary MATLAB toolbox distributed
by MathWorks.

Official website:

https://www.mathworks.com/products/simbiology.html

Both MATLAB and SimBiology are required.

Students should obtain access through their institution
or an appropriate license.

## Environment verification

Open MATLAB and navigate to the environments/simbiology
directory.

Run:

    test_environment

The verification script constructs a reaction-based model
of protein synthesis and degradation programmatically.

The numerical solution obtained using SUNDIALS is compared
against the analytical solution.

## Reference model

The model contains:

- One compartment.
- One molecular species.
- Two kinetic parameters.
- One synthesis reaction.
- One degradation reaction.

### Reactions

| Reaction | Rate expression |
|---|---|
| null -> P | k_syn * Cell |
| P -> null | k_deg * P * Cell |

The compartment volume is 1 L.

The model is mathematically equivalent to:

dP/dt = k_syn - k_deg * P

All parameter values are illustrative.

## Verification record

| Property | Result |
|---|---|
| Solver | SUNDIALS |
| Relative tolerance | 1e-9 |
| Absolute tolerance | 1e-12 |
| Absolute tolerance scaling | Disabled |
| Unit conversion | Enabled |
| Dimensional analysis | Enabled |
| Steady-state concentration | 10 nM |
| Maximum absolute error | 3.492e-08 nM |
| Acceptance threshold | 1e-06 nM |
| Verification status | PASS |

## Modeling principles

SimBiology projects should document:

- Compartments and compartment volumes.
- Species and initial conditions.
- Parameters and parameter units.
- Reactions and kinetic laws.
- Rules and events.
- Dosing schedules, when applicable.
- Solver configuration.
- Model assumptions.
- Simulation outputs.

Unit conversion and dimensional analysis should be
enabled whenever appropriate.

## Reproducibility

Whenever practical, models should be accompanied by
programmatic construction or execution scripts.

SimBiology project files may also be provided.

The scientific model should remain understandable
independently of the graphical user interface.

---

# Guia em português

## Sobre o ambiente

O SimBiology será utilizado para modelagem baseada
em reações, biologia de sistemas, PK/PD e farmacologia
quantitativa de sistemas.

A versão inicial de referência é SimBiology 25.1,
associada ao MATLAB R2025a Update 1.

## Instalação

O SimBiology é um toolbox proprietário do MATLAB.

Verifique a disponibilidade de uma licença acadêmica
na sua instituição.

https://www.mathworks.com/products/simbiology.html

## Verificação

Abra o MATLAB, navegue até a pasta environments/simbiology
e execute:

    test_environment

O script constrói um modelo de síntese e degradação
proteica utilizando reações bioquímicas.

Resultados esperados:

- Estado estacionário de 10 nM.
- Erro absoluto máximo inferior a 1e-6 nM.
- Mensagem de verificação bem-sucedida.
- Sobreposição das soluções numérica e analítica.

O teste inclui conversão de unidades e análise dimensional.

## Observações

Os modelos disponibilizados pela Mechanistica devem
documentar suas premissas biológicas, parâmetros,
equações, unidades e configurações numéricas.

A verificação computacional não substitui a validação
experimental de um modelo biológico.

## Contact | Contato

mechanistica@gmail.com

https://mechanistica.github.io/

---

*Mechanistica — Modeling the Mechanisms of Life*
