# ProTrails

PowerShell-based batch automation and engineering checks for PTC Creo Parametric.

**Status: Research and development — not yet a software release.**  
Current test platform: Creo Parametric 7.0.0.0, ProTrail 7.63 and Windows PowerShell 5.1.

## Project objective

The project investigates how the existing ProTrail utility can be combined with PowerShell and Creo-specific trail actions to automate repetitive CAD tasks, prepare manufacturing documentation and support engineering release checks.

The aim is to provide reusable workflows for local CAD files, without requiring manual interaction for every model or drawing.

## Verified results

The following results are based on practical tests with Creo 7, including unattended playback.

| Operation | Object type | Result |
| --- | --- | --- |
| Object selection and filtering | Parts, assemblies, drawings | Tested |
| Model information and regeneration | Parts | Tested |
| Mass properties | Parts | Tested |
| Parameter export | Parts | TXT and CSV generated |
| Normal model save | Parts | Tested using a custom trail action |
| Unit-system conversion | Parts | Tested using a custom trail action; regeneration must be checked |
| STEP, IGES, STL, DXF export | Parts | Export tested |
| PDF, DXF, DWG export | Drawings | Export tested; output depends on configuration |
| ProductView (PVZ) export | Drawings | Tested |
| HP-GL/2 plot data extraction | Drawings | Tested through PVZ extraction and decompression |
| STEP export | Assemblies | Imported into Inventor with component structure |
| IGES export | Assemblies | Imported into Inventor as multiple solid bodies with suitable import settings |
| STL export | Assemblies | Mesh imported into Creo and Inventor |
| ProductView (PVZ) export | Assemblies | Model tree and component names preserved in Creo View Express |
| Global interference | Assemblies | Calculation tested; automated report extraction pending |

These tests establish feasibility, not comprehensive production validation. Export profiles, drawing formats, pen tables, version compatibility and multi-sheet handling require further testing. Physical plotter compatibility of extracted HP-GL/2 data has not yet been verified.

## Automation approach

- PowerShell: input selection, batch orchestration, configuration and result validation.
- ProTrail: model retrieval, trail generation and Creo execution.
- Custom trail actions: replacement of legacy commands where required by the current Creo interface.
- J-Link: a possible extension for operations requiring more reliable access to model data.

A planned engineering release check will report interfering component pairs and prevent automated release/export when interference is detected or the check cannot be verified.

## Remaining work

- Adapt parameter creation and modification to the current Creo parameter interface.
- Complete interference report extraction and PASS/FAIL handling.
- Test assembly mass properties, material operations, family tables and remaining import/export functions.
- Map export profiles, plotter configuration files (PCF), pen tables (PNT) and drawing formats (FRM).
- Implement reusable scripts, setup/configuration and regression tests.

## Version strategy

Development currently targets Creo 7. A future migration to a newer Creo version will be handled by adapting the active implementation and archiving the previous platform files.

## Availability and licensing

No downloadable ProTrails software is published yet. This page documents the development progress and verified results.

ProTrail 7.63 is an existing third-party utility by Olaf Corten. This project is not an official PTC product and does not redistribute the ProTrail executable. Any future scripts and their licensing terms will be documented separately.

Always use test copies of CAD files and validate results before applying automated operations to production data.

Maintainer: Lajos Guba.
