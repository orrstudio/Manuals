-- Personal environment overrides.
-- Omarchy's default sets QT_QPA_PLATFORMTHEME=qtengine; we override to qt6ct
-- so Qt 6 apps (including QtPass) use the qt6ct dark theme instead.
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

-- HuggingFace cache lives on Terrabayt (moved from ~/.cache/huggingface, Dec 2026)
hl.env("HF_HOME", "/mnt/Terrabayt/Caches/huggingface")

-- Route OpenGL/EGL apps (GUI, Electron) to Intel iGPU (Mesa); CUDA/Ollama unaffected
hl.env("__EGL_VENDOR_LIBRARY_FILENAMES", "/usr/share/glvnd/egl_vendor.d/50_mesa.json")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "mesa")
