# azure-common-modules
Contains all common modules for reuse across projects

---

## Module Format
Module folders should always follow the same layout
*main.tf* contains resource
*outputs.tf* contains any resource outputs
*variables.tf* contains the required variables
*versions.tf* contains the azure provider and version

---

## Module Variables
Variables should be consistent across all resources to ensure ease when referencing and not overdoing the amount of variables needed for a project
The current variables list are as below

### For Naming
Resource name abbreviations follow the [Azure Cloud Adoption Framework](https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/ready/azure-best-practices/resource-abbreviations)
**service** - used for naming convention to detail what the resource is for *service = shared-infra*
**env**     - environment code, should be dv for dev, ts for test, and pr for prod
**index3**  - used for incremental naming to keep names unique 001, 002, 003

An example of these together would be *rg-shared-infra-pr001* 

## Module Tags
Modules should always be tagged using *git tag -a vX.X -m 'updating module...'* and then *git push origin vX.X*
This README.md will contain the current tag an updates as they are made in the **Module Versions** section

---

## Module Versions
**v1.0** resource_group module added