function PLUGIN:PostInstall(ctx)
    local sdk = ctx.sdkInfo["gitkraken"]
    local dest = sdk.path
    local os_type = RUNTIME.osType:lower()

    if os_type == "windows" then
        local nupkg = dest .. "\\gitkraken-" .. sdk.version .. "-full.nupkg"
        local cmd = string.format(
            'powershell -NoProfile -Command "'
                .. "$tmp = Join-Path $env:TEMP ('gk_' + [guid]::NewGuid().ToString('N')); "
                .. 'New-Item -ItemType Directory -Path $tmp | Out-Null; '
                .. "tar.exe -xf '%s' -C $tmp; "
                .. "$net45 = Join-Path $tmp 'lib\\net45'; "
                .. "if (Test-Path $net45) { Copy-Item -Path (Join-Path $net45 '*') -Destination '%s' -Recurse -Force }; "
                .. "Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue; "
                .. "Remove-Item -LiteralPath '%s' -Force -ErrorAction SilentlyContinue"
                .. '"',
            nupkg,
            dest,
            nupkg
        )
        local ok = os.execute(cmd)
        if not ok then
            error("Failed to unpack GitKraken nupkg into " .. dest)
        end
        return
    end

    if os_type == "darwin" then
        local dmg = dest .. "/installGitKraken.dmg"
        local cmd = string.format(
            'set -e; MNT=$(mktemp -d); hdiutil attach "%s" -nobrowse -quiet -mountpoint "$MNT"; '
                .. 'cp -R "$MNT/GitKraken.app" "%s/"; '
                .. 'hdiutil detach "$MNT" -quiet; rmdir "$MNT"; rm -f "%s"',
            dmg,
            dest,
            dmg
        )
        local ok = os.execute(cmd)
        if not ok then
            error("Failed to extract GitKraken.app from DMG into " .. dest)
        end
    end
end