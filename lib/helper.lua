local M = {}

-- Mappe (RUNTIME.osType, RUNTIME.archType, RUNTIME.envType)
-- vers le nom d'asset publié par FrankenPHP.
-- Assets publiés :
--   frankenphp-linux-x86_64-gnu  / frankenphp-linux-x86_64   (musl)
--   frankenphp-linux-aarch64-gnu / frankenphp-linux-aarch64  (musl)
--   frankenphp-mac-arm64
--   frankenphp-mac-x86_64
function M.asset_name()
    local os_type = RUNTIME.osType
    local arch = RUNTIME.archType
    local env_type = RUNTIME.envType -- "gnu", "musl", ou nil

    if os_type == "darwin" then
        if arch == "arm64" then
            return "frankenphp-mac-arm64"
        elseif arch == "amd64" or arch == "x86_64" then
            return "frankenphp-mac-x86_64"
        end
    elseif os_type == "linux" then
        local linux_arch
        if arch == "amd64" or arch == "x86_64" then
            linux_arch = "x86_64"
        elseif arch == "arm64" or arch == "aarch64" then
            linux_arch = "aarch64"
        else
            error("Architecture Linux non supportée : " .. tostring(arch))
        end
        -- FrankenPHP publie une variante -gnu pour glibc,
        -- et sans suffixe pour musl.
        local suffix = (env_type == "gnu") and "-gnu" or ""
        return "frankenphp-linux-" .. linux_arch .. suffix
    end

    error("Plateforme non supportée : " .. tostring(os_type) .. "/" .. tostring(arch))
end

return M
