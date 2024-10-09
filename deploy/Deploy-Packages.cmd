@echo off
REM Deploys every ispac to the SSIS catalog.
for %%%%p in (packages\*) do ISDeploymentWizard.exe /S /SP:"%%%%p"
