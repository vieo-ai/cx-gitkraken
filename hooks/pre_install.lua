function PLUGIN:PreInstall(ctx)
    local version = tostring(ctx.version):gsub("^v", "")
    local os_type = RUNTIME.osType:lower()
    local arch = RUNTIME.archType == "arm64" and "arm64" or "x64"

    if os_type == "windows" then
        return {
            version = version,
            url = "https://api.gitkraken.dev/releases/production/windows/"
                .. arch
                .. "/"
                .. version
                .. "/gitkraken-"
                .. version
                .. "-full.nupkg",
        }
    end

    if os_type == "darwin" then
        return {
            version = version,
            url = "https://api.gitkraken.dev/releases/production/darwin/" .. arch .. "/active/installGitKraken.dmg",
        }
    end

    return {
        version = version,
        url = "https://api.gitkraken.dev/releases/production/linux/x64/" .. version .. "/gitkraken-amd64.tar.gz",
    }
end