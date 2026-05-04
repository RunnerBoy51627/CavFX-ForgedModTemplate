#include "../include/CavFXForged.h"

#include <stdio.h>

/*
    Example CavFX Forged mod.

    Keep CAVFX_PLUGIN_MARKER at global scope.
    CavFX uses this exported marker to detect valid Forged mods.
*/
CAVFX_PLUGIN_MARKER

#ifdef _WIN32
#define EXPORT __declspec(dllexport)
#else
#define EXPORT __attribute__((visibility("default")))
#endif

EXPORT void CavFXMod_Load(void) {
    printf("[ExampleForgedMod] Loaded!\n");
}

EXPORT void CavFXMod_Unload(void) {
    printf("[ExampleForgedMod] Unloaded!\n");
}

EXPORT void CavFXMod_Update(void) {
    /* Called every frame/tick later when the loader supports update hooks. */
}
