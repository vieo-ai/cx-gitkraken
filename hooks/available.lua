local http = require("http")

function PLUGIN:Available(ctx)
    local os_type = RUNTIME.osType:lower()
    local arch = RUNTIME.archType == "arm64" and "arm64" or "x64"
    local url = "https://api.gitkraken.dev/releases/production/windows/" .. arch .. "/RELEASES"
    if os_type == "darwin" then
        url = "https://api.gitkraken.dev/releases/production/darwin/" .. arch .. "/RELEASES"
    elseif os_type == "linux" then
        url = "https://api.gitkraken.dev/releases/production/linux/x64/RELEASES"
    end

    local resp, err = http.get({ url = url })
    if err ~= nil then
        error("Failed to fetch GitKraken releases: " .. err)
    end
    if resp.status_code ~= 200 then
        error("GitKraken release server returned status " .. resp.status_code)
    end

    local seen = {}
    local versions = {}
    for ver in resp.body:gmatch("gitkraken%-([%d%.]+)%-") do
        if not seen[ver] then
            seen[ver] = true
            table.insert(versions, { version = ver })
        end
    end

    if #versions == 0 then
        for ver in resp.body:gmatch("([%d]+%.[%d]+%.[%d]+)") do
            if not seen[ver] then
                seen[ver] = true
                table.insert(versions, { version = ver })
            end
        end
    end

    return versions
end