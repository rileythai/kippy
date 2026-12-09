# 04: MONASH seq file reader and shared convbuild module

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

Read MONASH seq files into the viewer: mass shells, convection zones, an approximate energy layer, and colour fields for temperature, density, pressure, luminosity and seven reaction rates. The record builders shared with the MESA reader move into one common module. Seq files are recognised by their name.

## Done when

- [x] A 40-model seq fixture draws with the temperature and epsnuc colour fields.
- [x] A 10363-model .cnv file and convdump show no regression.

## Log

- 2026-09-09: seq reader and convbuild module (7548468). The seq epsnuc layer is approximate (record 0024).
- 2026-10-21: closed at the PLAN.md conversion: done.
