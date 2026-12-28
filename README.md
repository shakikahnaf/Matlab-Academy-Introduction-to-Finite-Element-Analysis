# Matlab Academy - Introduction to Finite Element Analysis with MATLAB

My completed work from the **Introduction to Finite Element Analysis with MATLAB** course on MathWorks [MATLAB Academy](https://matlabacademy.mathworks.com/): one live script per lesson, with the tasks solved.

**Author:** Shakik Ahnaf, M.Sc. student at Università degli Studi della Tuscia (Unitus), Italy

Structural FEA with the Partial Differential Equation Toolbox, built around a copper–steel bimetallic strip and then applied to a truss bridge and an aircraft wing.

## Contents

| Chapter | Topics |
|---|---|
| 2. Create a Geometry | `multicuboid`, stacked cells, labelling faces/edges/cells |
| 3. Finite Element Models | `femodel` with a structural static analysis |
| 4. Generate a Mesh | `generateMesh`, `Hmin` mesh refinement |
| 5. Material Properties, BCs & Loads | `materialProperties`, `faceBC`, `cellLoad` (thermal load) |
| 6. Obtain Solutions | `solve`, Visualize PDE Results task |
| 7. Analyze Results | Validation against the analytical bimetallic-strip deflection, parametric sweep over material pairs |
| 8. Additional Applications | Truss bridge under gravity and traffic load (von Mises stress), modal analysis of an aircraft wing |

`Matlab Codes for Finite Element Analysis.pdf` collects the course code in one document.

## Running the files
- The `.m` files are plain-text live scripts (MATLAB R2025a or newer) and need the **Partial Differential Equation Toolbox**.
- Some scripts load course data files (e.g. `materialProperties.mat`, `bridge.step`, `wing.stl`) that are provided inside the MATLAB Academy course and are not included here.

## Note
Course content and task descriptions are © The MathWorks, Inc. The solutions are my own work.
