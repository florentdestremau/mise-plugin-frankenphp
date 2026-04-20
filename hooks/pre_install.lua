function PLUGIN:PreInstall(ctx)
    local helper = require("helper")
    local version = ctx.version
    local asset = helper.asset_name()

    local url = "https://github.com/php/frankenphp/releases/download/v"
        .. version .. "/" .. asset

    return {
        version = version,
        url = url,
        note = "FrankenPHP " .. version .. " (" .. asset .. ")",
    }
end
