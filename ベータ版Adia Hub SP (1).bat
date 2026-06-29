local original_loadstring = loadstring;

function loadstring(code, chunkname)
    if type(code) == "string" then
        code = code:gsub('"NixHub"', '"Adia Hub SP"')
        code = code:gsub("'NixHub'", "'Adia Hub SP'")
        print("🔧 Code length after replace:", #code)  -- 置換後のサイズ確認
    end
    return original_loadstring(code, chunkname)
end

local success, result = pcall(function()
    local scriptContent = game:HttpGet("https://rawscripts.net/raw/Anti-Magic-Update-Sailor-Piece-Nix-Hub-No-Key-OPENSOURCE-207486")
    print("📥 Loaded script length:", #scriptContent)
    return loadstring(scriptContent)()
end)

if not success then
    warn("❌ Script execution failed:", result)
end