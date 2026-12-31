# Capella-Simulink-Connector Toolbox

Project to develop the toolbox to be installed when deploying the Connector for Capella and Simulink®.
This toolbox will provide:
- Templates (models, projects)
- Blockset libraries
- Utilities

The `Build MATLAB toolbox` GitHub Actions workflow builds the Eclipse plug-ins
with the `matlab-toolbox` Maven profile, then packages the toolbox using MATLAB
R2021a. The profile replaces the generated JARs in `java_lib` and copies the
HTML documentation from the documentation plug-in. The workflow verifies the
five JARs, their installation configuration, and Java class loading before
uploading the `.mltbx` as an artifact. Stateflow is required only for importing
modes and state machines.

## MATLAB project and packaging files

This folder contains two `.prj` files with different purposes:

- `Capella-Simulink-Connector.prj` is the MATLAB development project. Its
  definition is stored in `resources/project/` and manages the project
  environment, paths, files, and labels.
- `ToolboxPackaging.prj` is a legacy toolbox packaging configuration. The
  GitHub Actions workflow uses it with MATLAB R2021a to build the `.mltbx`.
  It defines the package metadata, required products, release compatibility,
  and packaging exclusions.

These files share an extension but are not interchangeable. MATLAB R2021a
requires the legacy packaging configuration for `packageToolbox`; the newer
project-based packaging task is available from R2025a. The automated GitHub Actions
build uses `ToolboxPackaging.prj`, not the project task configured in MATLAB.
Keep the packaging configuration up to date when release metadata changes.
