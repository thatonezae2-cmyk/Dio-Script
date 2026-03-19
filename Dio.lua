local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer

---------------------------------------------------------
-- UI: DIO MOVE NAMES
---------------------------------------------------------
local gui = player.PlayerGui.Main

local skillOne = gui.Moveset['Lapse Blue'].ItemName
local skillTwo = gui.Moveset['Reversal Red'].ItemName
local skillThree = gui.Moveset['Rapid Punches'].ItemName
local skillFour = gui.Moveset['Twofold Kick'].ItemName
local ultTitle = gui.Ultimate.Title

skillOne.Text = "Knife Throw"
skillTwo.Text = "Time Stop"
skillThree.Text = "Barrage"
skillFour.Text = "Road Roller"
ultTitle.Text = "Greatest High"

---------------------------------------------------------
-- UNIFIED DIO MOVE MAPPING
---------------------------------------------------------
local DIO_MOVE_MAP = {
    [ "cursedStrike" ] = "Knife Throw",
    [ "crushingBlow" ] = "Time Stop",
    [ "divergentFist" ] = "Barrage",
    [ "roughEnergy2" ] = "Road Roller",
    [ "roughEnergy3" ] = "Greatest High"
}

---------------------------------------------------------
-- SKILL 1 BLOCK (Isolated)
---------------------------------------------------------
local Skill1 = {}

Skill1.cursedStrikeANIM = ReplicatedStorage.Animations.Itadori.CursedStrike
Skill1.roughEnergyANIM = ReplicatedStorage.Animations.Hakari.RoughEnergy
Skill1.shadowSwarm1ANIM = ReplicatedStorage.Animations.Choso.WingKing

Skill1.VFX = {
    groundWave = game.ReplicatedStorage.Utils.Megumi.Mahoraga.Parry.Scream,
}

Skill1.loaded = {}
Skill1.activeVFX = {}
Skill1.isActive = false

function Skill1.createVFX(name, character)
    local template = Skill1.VFX[name]
    if not template then return end
    local hrp = character:WaitForChild("HumanoidRootPart")
    local v = template:Clone()
    v.Parent = hrp
    Skill1.activeVFX[name] = v
end

function Skill1.playVFX(name, amount)
    local v = Skill1.activeVFX[name]
    if not v then return end
    for _, p in ipairs(v:GetChildren()) do
        if p:IsA("ParticleEmitter") then
            p:Emit(amount or 15)
            p.Enabled = true
        end
    end
end

function Skill1.stopVFX(name)
    local v = Skill1.activeVFX[name]
    if not v then return end
    for _, p in ipairs(v:GetChildren()) do
        if p:IsA("ParticleEmitter") then
            p.Enabled = false
        end
    end
end

function Skill1.cleanupVFX(name)
    if Skill1.activeVFX[name] then
        Skill1.activeVFX[name]:Destroy()
        Skill1.activeVFX[name] = nil
    end
end

function Skill1.loadAnim(animId, character)
    local hum = character:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local anim = Instance.new("Animation")
    anim.AnimationId = animId
    return hum:LoadAnimation(anim)
end

function Skill1.play(player)
    if Skill1.isActive then return end
    Skill1.isActive = true

    local char = player.Character
    if not char then return end

    if not Skill1.loaded.roughEnergy then
        Skill1.loaded.roughEnergy = Skill1.loadAnim(Skill1.roughEnergyANIM.AnimationId, char)
        Skill1.loaded.shadowSwarm1 = Skill1.loadAnim(Skill1.shadowSwarm1ANIM.AnimationId, char)
    end

    for _, t in pairs(char.Humanoid:GetPlayingAnimationTracks()) do t:Stop() end

    Skill1.createVFX("groundWave", char)

    task.spawn(function()
        Skill1.loaded.roughEnergy:Play()
        task.wait(0.2)
        Skill1.playVFX("groundWave", 15)

        task.wait(0.2)
        Skill1.loaded.roughEnergy:Stop()
        Skill1.loaded.shadowSwarm1:Play()
        Skill1.stopVFX("groundWave")

        task.wait(2)
        Skill1.loaded.shadowSwarm1:Stop()

        task.wait(0.5)
        Skill1.cleanupVFX("groundWave")

        Skill1.isActive = false
    end)
end

function Skill1.onPlayed(track)
    if track.Animation.AnimationId == Skill1.cursedStrikeANIM.AnimationId then
        Skill1.play(player)
    end
end

---------------------------------------------------------
-- SKILL 2 BLOCK (Isolated)
---------------------------------------------------------
local Skill2 = {}

Skill2.crushingBlowANIM = ReplicatedStorage.Animations.Itadori.CrushingBlow
Skill2.roughEnergyANIM = ReplicatedStorage.Animations.Choso.Melee.Down

Skill2.VFX = {
    groundWave = game.ReplicatedStorage.Utils.Mahito.Worms.WormLaunch.groundwaveing,
}

Skill2.loaded = {}
Skill2.activeVFX = {}
Skill2.isActive = false

function Skill2.createVFX(name, character)
    local template = Skill2.VFX[name]
    if not template then return end
    local hrp = character:WaitForChild("HumanoidRootPart")
    local v = template:Clone()
    v.Parent = hrp
    Skill2.activeVFX[name] = v
end

function Skill2.playVFX(name, amount)
    local v = Skill2.activeVFX[name]
    if not v then return end
    for _, p in ipairs(v:GetChildren()) do
        if p:IsA("ParticleEmitter") then
            p:Emit(amount or 15)
            p.Enabled = true
        end
    end
end

function Skill2.stopVFX(name)
    local v = Skill2.activeVFX[name]
    if not v then return end
    for _, p in ipairs(v:GetChildren()) do
        if p:IsA("ParticleEmitter") then
            p.Enabled = false
        end
    end
end

function Skill2.cleanupVFX(name)
    if Skill2.activeVFX[name] then
        Skill2.activeVFX[name]:Destroy()
        Skill2.activeVFX[name] = nil
    end
end

function Skill2.loadAnim(animId, character)
    local hum = character:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local anim = Instance.new("Animation")
    anim.AnimationId = animId
    return hum:LoadAnimation(anim)
end

function Skill2.play(player)
    if Skill2.isActive then return end
    Skill2.isActive = true

    local char = player.Character
    if not char then return end

    if not Skill2.loaded.roughEnergy then
        Skill2.loaded.roughEnergy = Skill2.loadAnim(Skill2.roughEnergyANIM.AnimationId, char)
    end

    for _, t in pairs(char.Humanoid:GetPlayingAnimationTracks()) do t:Stop() end

    Skill2.createVFX("groundWave", char)

    task.spawn(function()
        Skill2.loaded.roughEnergy:Play()
        task.wait(0.2)
        Skill2.playVFX("groundWave", 15)

        task.wait(0.5)
        Skill2.loaded.roughEnergy:Stop()
        Skill2.stopVFX("groundWave")

        task.wait(0.5)
        Skill2.cleanupVFX("groundWave")

        Skill2.isActive = false
    end)
end

function Skill2.onPlayed(track)
    if track.Animation.AnimationId == Skill2.crushingBlowANIM.AnimationId then
        Skill2.play(player)
    end
end

---------------------------------------------------------
-- SKILL 3 BLOCK (Isolated)
---------------------------------------------------------
local Skill3 = {}

Skill3.divergentFist1 = ReplicatedStorage.Animations.Itadori.Variants.DivergentFist1
Skill3.roughEnergyANIM = ReplicatedStorage.Animations.Mahito.FocusStrike

Skill3.VFX = {
    groundWave = game.ReplicatedStorage.Utils.Gojo.LapseBlue.Infinity.Attachment,
}

Skill3.loaded = {}
Skill3.activeVFX = {}
Skill3.isActive = false

function Skill3.createVFX(name, character)
    local template = Skill3.VFX[name]
    if not template then return end
    local hrp = character:WaitForChild("HumanoidRootPart")
    local v = template:Clone()
    v.Parent = hrp
    Skill3.activeVFX[name] = v
end

function Skill3.playVFX(name, amount)
    local v = Skill3.activeVFX[name]
    if not v then return end
    for _, p in ipairs(v:GetChildren()) do
        if p:IsA("ParticleEmitter") then
            p:Emit(amount or 15)
            p.Enabled = true
        end
    end
end

function Skill3.stopVFX(name)
    local v = Skill3.activeVFX[name]
    if not v then return end
    for _, p in ipairs(v:GetChildren()) do
        if p:IsA("ParticleEmitter") then
            p.Enabled = false
        end
    end
end

function Skill3.cleanupVFX(name)
    if Skill3.activeVFX[name] then
        Skill3.activeVFX[name]:Destroy()
        Skill3.activeVFX[name] = nil
    end
end

function Skill3.loadAnim(animId, character)
    local hum = character:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local anim = Instance.new("Animation")
    anim.AnimationId = animId
    return hum:LoadAnimation(anim)
end

function Skill3.play(player)
    if Skill3.isActive then return end
    Skill3.isActive = true

    local char = player.Character
    if not char then return end

    if not Skill3.loaded.rapidPunches then
        Skill3.loaded.rapidPunches = Skill3.loadAnim(Skill3.roughEnergyANIM.AnimationId, char)
    end

    for _, t in pairs(char.Humanoid:GetPlayingAnimationTracks()) do t:Stop() end

    Skill3.createVFX("groundWave", char)

    task.spawn(function()
        Skill3.loaded.rapidPunches:Play()
        task.wait(0.2)
        Skill3.playVFX("groundWave", 15)

        task.wait(0.5)
        Skill3.loaded.rapidPunches:Stop()
        Skill3.stopVFX("groundWave")

        task.wait(0.5)
        Skill3.cleanupVFX("groundWave")

        Skill3.isActive = false
    end)
end

function Skill3.onPlayed(track)
    if track.Animation.AnimationId == Skill3.divergentFist1.AnimationId then
        Skill3.play(player)
    end
end

---------------------------------------------------------
-- CHARACTER SETUP (Unified)
---------------------------------------------------------
local function setupCharacter(character)
    character:WaitForChild("Humanoid").AnimationPlayed:Connect(function(track)
        Skill1.onPlayed(track)
        Skill2.onPlayed(track)
        Skill3.onPlayed(track)
    end)
end

setupCharacter(player.Character or player.CharacterAdded:Wait())
player.CharacterAdded:Connect(setupCharacter)

