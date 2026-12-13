function PLUGIN:EnvKeys(ctx)
    local mainPath = ctx.path
    local os_type = RUNTIME.osType:lower()

    if os_type == "darwin" then
        return {
            { key = "GITKRAKEN_HOME", value = mainPath },
            { key = "PATH", value = mainPath .. "/GitKraken.app/Contents/MacOS" },
        }
    end

    if os_type == "linux" then
        return {
            { key = "GITKRAKEN_HOME", value = mainPath },
            { key = "PATH", value = mainPath .. "/gitkraken" },
        }
    end

    return {
        { key = "GITKRAKEN_HOME", value = mainPath },
        { key = "PATH", value = mainPath },
    }
end