# CavFX Forged Mod Author Guide

## Basic mod structure

```txt
YourMod/
├─ Makefile
├─ forged.mod.json
├─ include/
│  └─ CavFXForged.h
├─ src/
│  └─ mod.c
├─ assets/
└─ config/
```

## Required exports

Your mod must export:

```c
CAVFX_PLUGIN_MARKER
```

Recommended lifecycle functions:

```c
CavFXMod_Load()
CavFXMod_Unload()
CavFXMod_Update()
```

## Manifest

Every mod needs:

```json
{
  "modloader": "CavFX-Forged",
  "game": "CavFX",
  "id": "your_mod_id",
  "name": "Your Mod",
  "version": "1.0.0",
  "author": "YourName",
  "entry": "YourMod.dll"
}
```

## Compatibility rule

If a mod does not export the CavFX Forged marker, CavFX should show:

```txt
This Modloader Isn't Compatible with CavFX.
```
