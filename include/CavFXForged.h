#ifndef CAVFX_FORGED_H
#define CAVFX_FORGED_H

#define CAVFX_FORGED_NAME       "CavFX-Forged"
#define CAVFX_FORGED_GAME       "CavFX"
#define CAVFX_FORGED_API        1

#ifdef _WIN32
#define CAVFX_FORGED_EXPORT __declspec(dllexport)
#else
#define CAVFX_FORGED_EXPORT __attribute__((visibility("default")))
#endif

#define CAVFX_PLUGIN_MARKER \
    CAVFX_FORGED_EXPORT const char CavFX_Forged_Modloader[] = CAVFX_FORGED_NAME; \
    CAVFX_FORGED_EXPORT const char CavFX_Forged_Game[] = CAVFX_FORGED_GAME; \
    CAVFX_FORGED_EXPORT int CavFX_Forged_API = CAVFX_FORGED_API;

#endif
