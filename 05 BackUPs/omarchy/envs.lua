-- Personal environment overrides.
-- Omarchy's default sets QT_QPA_PLATFORMTHEME=qtengine; we override to qt6ct
-- so Qt 6 apps (including QtPass) use the qt6ct dark theme instead.
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

-- HuggingFace cache lives on Terrabayt (moved from ~/.cache/huggingface, Dec 2026)
hl.env("HF_HOME", "/mnt/Terrabayt/Caches/huggingface")
