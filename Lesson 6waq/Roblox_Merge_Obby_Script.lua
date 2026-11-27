-- ==============================================================================
-- ROBLOX STUDIO: "MERGE TO JUMP HIGHER" OBBY SYSTEM (12 TIERS)
-- Place this Script inside ServerScriptService
-- ==============================================================================
-- 12 Tiers of Jump Coils:
-- 1. Wood Spring (+0%)
-- 2. Bronze Coil (+45%)
-- 3. Silver Spring (+90%)
-- 4. Golden Coil (+140%)
-- 5. Diamond Spring (+195%)
-- 6. Emerald Coil (+250%)
-- 7. Void Plasma (+315%)
-- 8. Magma Fire Coil (+385%)
-- 9. Galaxy Star Coil (+460%)
-- 10. Divine Moon Coil (+545%)
-- 11. Solar Flare Coil (+640%)
-- 12. Infinity Crown (+750% GOD JUMP!)
-- ==============================================================================

local Players = game:GetService("Players")

local COIL_TIERS = {
    [1]  = { Name = "Wood Spring",       JumpPower = 50,  Color = Color3.fromRGB(139, 90, 43),   BoostText = "+0%" },
    [2]  = { Name = "Bronze Coil",       JumpPower = 72,  Color = Color3.fromRGB(217, 119, 6),   BoostText = "+45%" },
    [3]  = { Name = "Silver Spring",     JumpPower = 95,  Color = Color3.fromRGB(180, 180, 180), BoostText = "+90%" },
    [4]  = { Name = "Golden Coil",       JumpPower = 120, Color = Color3.fromRGB(255, 215, 0),   BoostText = "+140%" },
    [5]  = { Name = "Diamond Spring",    JumpPower = 150, Color = Color3.fromRGB(56, 189, 248),  BoostText = "+195%" },
    [6]  = { Name = "Emerald Coil",      JumpPower = 180, Color = Color3.fromRGB(16, 185, 129),  BoostText = "+250%" },
    [7]  = { Name = "Void Plasma",       JumpPower = 215, Color = Color3.fromRGB(168, 85, 247),  BoostText = "+315%" },
    [8]  = { Name = "Magma Fire Coil",   JumpPower = 255, Color = Color3.fromRGB(249, 115, 22),  BoostText = "+385%" },
    [9]  = { Name = "Galaxy Star Coil",  JumpPower = 300, Color = Color3.fromRGB(99, 102, 241),  BoostText = "+460%" },
    [10] = { Name = "Divine Moon Coil",  JumpPower = 350, Color = Color3.fromRGB(236, 72, 153),  BoostText = "+545%" },
    [11] = { Name = "Solar Flare Coil",  JumpPower = 410, Color = Color3.fromRGB(251, 191, 36),  BoostText = "+640%" },
    [12] = { Name = "Infinity Crown",    JumpPower = 480, Color = Color3.fromRGB(255, 255, 255), BoostText = "+750% GOD JUMP" }
}

Players.PlayerAdded:Connect(function(player)
    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    leaderstats.Parent = player

    local wins = Instance.new("IntValue")
    wins.Name = "Wins"
    wins.Value = 0
    wins.Parent = leaderstats

    local coins = Instance.new("IntValue")
    coins.Name = "Coins"
    coins.Value = 60
    coins.Parent = leaderstats

    local jumpTier = Instance.new("IntValue")
    jumpTier.Name = "JumpTier"
    jumpTier.Value = 1
    jumpTier.Parent = leaderstats

    local inventory = Instance.new("Folder")
    inventory.Name = "Inventory"
    inventory.Parent = player

    -- Start with three Tier 1 springs
    for i = 1, 3 do
        local item = Instance.new("IntValue")
        item.Name = "Item_" .. i
        item.Value = 1
        item.Parent = inventory
    end

    player.CharacterAdded:Connect(function(character)
        local humanoid = character:WaitForChild("Humanoid")
        humanoid.UseJumpPower = true
        updatePlayerJumpPower(player)
    end)
end)

function updatePlayerJumpPower(player)
    local inv = player:FindFirstChild("Inventory")
    local character = player.Character
    if not inv or not character then return end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end

    local maxTier = 1
    for _, item in ipairs(inv:GetChildren()) do
        if item.Value > maxTier then
            maxTier = item.Value
        end
    end

    local tierData = COIL_TIERS[maxTier] or COIL_TIERS[1]
    humanoid.JumpPower = tierData.JumpPower

    if player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("JumpTier") then
        player.leaderstats.JumpTier.Value = maxTier
    end

    print(player.Name .. " equipped " .. tierData.Name .. " (JumpPower: " .. humanoid.JumpPower .. ")")
end

local function mergeItems(player, slotA, slotB)
    local inv = player:FindFirstChild("Inventory")
    if not inv then return false end

    local itemA = inv:FindFirstChild("Item_" .. slotA)
    local itemB = inv:FindFirstChild("Item_" .. slotB)

    if itemA and itemB and itemA.Value == itemB.Value and itemA.Value < #COIL_TIERS then
        local currentTier = itemA.Value
        local nextTier = currentTier + 1

        itemA.Value = nextTier
        itemB:Destroy()

        updatePlayerJumpPower(player)
        return true
    end
    return false
end

print("✅ 'Merge to Jump Higher' Obby (12 Tiers) Loaded!")
