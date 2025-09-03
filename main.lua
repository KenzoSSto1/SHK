-- KRNL All-in-One Setup

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

-- 1. Buat RemoteEvent di ReplicatedStorage
local remoteName = "CustomExecutorRemote"
local remote = ReplicatedStorage:FindFirstChild(remoteName)
if not remote then
    remote = Instance.new("RemoteEvent")
    remote.Name = remoteName
    remote.Parent = ReplicatedStorage
    print("✅ RemoteEvent dibuat otomatis di ReplicatedStorage")
end

-- 2. Buat flag LoadstringEnable di ServerScriptService
local flagName = "LoadstringEnabled"
if not ServerScriptService:FindFirstChild(flagName) then
    local flag = Instance.new("BoolValue")
    flag.Name = flagName
    flag.Value = true
    flag.Parent = ServerScriptService
    print("✅ LoadstringEnabled = true di ServerScriptService")
end

-- 3. Tambahkan Script di Workspace
local workspaceScriptName = "AutoLoadstringHandler"
if not Workspace:FindFirstChild(workspaceScriptName) then
    local wsScript = Instance.new("Script")
    wsScript.Name = workspaceScriptName
    wsScript.Source = [[
local server = Instance.new("RemoteEvent", game:GetService("ReplicatedStorage"))
server.OnServerEvent:Connect(function(player, SS)
    local LoadstringEnable = game:GetService("ServerScriptService"):FindFirstChild("LoadstringEnabled")
    if LoadstringEnabled and LoadstringEnabled.Value then
        local func, err = loadstring(SS)
        if func then
            local success, msg = pcall(func)
            if not success then
                warn(player.Name.." execution error: "..msg)
            end
        else
            warn(player.Name.." loadstring error: "..err)
        end
    else
        warn(player.Name.." mencoba execute tapi LoadstringEnabled = false")
    end
end)
print("✅ Workspace Script loadstring handler aktif!")
]]
    wsScript.Parent = Workspace
    print("✅ Script otomatis dibuat di Workspace")
else
    print("⚠️ Script handler sudah ada di Workspace")
end
