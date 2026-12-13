--- Exports environment variables and path adjustments for Mise
--- Documentation: https://mise.jdx.dev/tool-plugin-development.html#envkeys-hook
--- @param ctx {path: string, version: string} Context
function PLUGIN:EnvKeys(ctx)
    local mainPath = ctx.path
    local os_type = RUNTIME.osType:lower()

    if os_type == "darwin" then
        return {
            { key = "GITKRAKEN_HOME", value = mainPath },
            { key = "PATH", value = mainPath .. "/GitKraken.app/Contents/MacOS" },
        }
    end

    return {
        { key = "GITKRAKEN_HOME", value = mainPath },
        { key = "PATH", value = mainPath },
    }
end