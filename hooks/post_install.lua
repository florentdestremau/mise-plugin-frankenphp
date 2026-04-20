function PLUGIN:PostInstall(ctx)
    local helper = require("helper")
    local rootPath = ctx.rootPath
    local sdkInfo = ctx.sdkInfo["php"]
    local installPath = sdkInfo.path

    -- Quand vfox télécharge un binaire brut (pas une archive),
    -- il le place tel quel dans installPath sous son nom d'origine.
    local asset = helper.asset_name()
    local downloaded = installPath .. "/" .. asset

    -- On crée un sous-dossier bin/ propre.
    os.execute("mkdir -p " .. installPath .. "/bin")

    -- On y déplace le binaire FrankenPHP sous un nom canonique.
    local frankenphp_bin = installPath .. "/bin/frankenphp"
    local mv_rc = os.execute("mv " .. downloaded .. " " .. frankenphp_bin)
    if mv_rc ~= 0 and mv_rc ~= true then
        error("Impossible de déplacer le binaire FrankenPHP")
    end
    os.execute("chmod +x " .. frankenphp_bin)

    -- Wrapper `php` qui relaie vers `frankenphp php-cli`.
    -- On utilise exec pour éviter un process intermédiaire.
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
