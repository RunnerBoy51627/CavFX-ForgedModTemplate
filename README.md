# CavFX Forged Mod Template

Starter repo for making CavFX Forged mods.

## Build

```sh
make
```

Output:

```txt
build/ExampleForgedMod.dll
build/package/ExampleForgedMod/
```

## Install into CavFX

Copy the package folder into:

```txt
CavFX/ForgedCore/mods/ExampleForgedMod/
```

or copy the DLL directly into your Forged mods/plugin test folder if your current loader supports that.

## Required marker

Every CavFX Forged mod must include:

```c
#include "CavFXForged.h"

CAVFX_PLUGIN_MARKER
```

Without it, CavFX should reject the mod as incompatible.
