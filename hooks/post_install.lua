function PLUGIN:PostInstall(ctx)
    local helper = require("helper")
    local installPath = ctx.rootPath

    local asset = helper.asset_name()
    local downloaded = installPath .. "/" .. asset

    os.execute("mkdir -p " .. installPath .. "/bin")

    local frankenphp_bin = installPath .. "/bin/frankenphp"
    os.execute("mv " .. downloaded .. " " .. frankenphp_bin)
    os.execute("chmod +x " .. frankenphp_bin)

    local php_wrapper = installPath .. "/bin/php"
    local f, ferr = io.open(php_wrapper, "w")
    if not f then
        error("Impossible de créer le wrapper php : " .. tostring(ferr))
    end
    f:write("#!/usr/bin/env sh\n")
    f:write('exec "' .. frankenphp_bin .. '" php-cli "$@"\n')
    f:close()
    os.execute("chmod +x " .. php_wrapper)
end
