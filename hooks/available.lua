function PLUGIN:Available(ctx)
    local http = require("http")
    local json = require("json")

    local resp, err = http.get({
        url = "https://api.github.com/repos/php/frankenphp/releases?per_page=100",
        headers = { ["Accept"] = "application/vnd.github+json" },
    })
    if err ~= nil then
        error("Échec récupération des releases FrankenPHP : " .. err)
    end
    if resp.status_code ~= 200 then
        error("GitHub a répondu " .. tostring(resp.status_code))
    end

    local releases = json.decode(resp.body)
    local result = {}
    for _, r in ipairs(releases) do
        if not r.prerelease and not r.draft then
            local version = r.tag_name:gsub("^v", "")
            table.insert(result, { version = version, note = r.name })
        end
    end
    return result
end
