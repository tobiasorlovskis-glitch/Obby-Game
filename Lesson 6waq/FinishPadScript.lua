-- ==========================================
-- FINISH / WIN PAD SCRIPT FOR ROBLOX OBBY
-- ==========================================
-- Instructions:
-- 1. Create your Finish Pad part in Roblox Studio.
-- 2. Ensure the Finish Pad is "Anchored" (Checked in Properties).
-- 3. Right-click the Finish Pad -> Insert Object -> Script.
-- 4. Paste this code into that script.
-- ==========================================

local finishPad = script.Parent
local debounce = {}

-- Sound effect (Optional: replace SoundId with any Roblox sound ID you like)
local winSound = Instance.new("Sound")
winSound.SoundId = "rbxassetid://6023775085" -- Victory fanfare sound
winSound.Volume = 1
winSound.Parent = finishPad

-- Confetti / Firework Particle Emitter
local particles = Instance.new("ParticleEmitter")
particles.Texture = "rbxassetid://258127006" -- Sparkle/confetti texture
particles.Rate = 0 -- Only emit when touched
particles.Lifetime = NumberRange.new(1, 2)
particles.Speed = NumberRange.new(10, 25)
particles.SpreadAngle = Vector2.new(45, 45)
particles.Parent = finishPad

local function onTouch(hit)
    local character = hit.Parent
    local humanoid = character:FindFirstChildWhichIsA("Humanoid")
    local player = game.Players:GetPlayerFromCharacter(character)
    
    -- Check that it's a living player who hasn't just touched it
    if player and humanoid and humanoid.Health > 0 and not debounce[player] then
        debounce[player] = true
        
        print(player.Name .. " has completed the Obby! 🎉")
        
        -- Play sound & emit particles
        winSound:Play()
        particles:Emit(60)
        
        -- Show congratulations message via hint or UI
        local message = Instance.new("Hint")
        message.Text = "🏆 " .. player.Name .. " finished the Obby! 🏆"
        message.Parent = workspace
        
        -- If you have a leaderstats "Stage" or "Wins" system:
        local leaderstats = player:FindFirstChild("leaderstats")
        if leaderstats and leaderstats:FindFirstChild("Wins") then
            leaderstats.Wins.Value = leaderstats.Wins.Value + 1
        end
        
        task.wait(3)
        message:Destroy()
        
        -- Reset debounce after cooldown
        task.wait(2)
        debounce[player] = nil
    end
end

finishPad.Touched:Connect(onTouch)
