--[[
    Full Visual Models
    Anime Girl (катана)
    Anime Zelensky (пистолет)
    Anime Putin (нож)
    Minecraft Hitler (блочный)
    
    Просто вставь и запусти
]]

local function CreatePart(properties)
    local part = Instance.new("Part")
    part.Anchored = false
    part.CanCollide = false
    part.Material = Enum.Material.SmoothPlastic
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth
    for k, v in pairs(properties) do
        part[k] = v
    end
    return part
end

local function Weld(part0, part1)
    local weld = Instance.new("WeldConstraint")
    weld.Part0 = part0
    weld.Part1 = part1
    weld.Parent = part0
end

local function ClearOld()
    for _, obj in ipairs(workspace:GetChildren()) do
        if obj:IsA("Model") and (
            obj.Name == "AnimeGirl" or
            obj.Name == "AnimeZelensky" or
            obj.Name == "AnimePutin" or
            obj.Name == "MinecraftHitler"
        ) then
            obj:Destroy()
        end
    end
end

ClearOld()

-------------------------------------------------
-- 1. Anime Girl (розовая, с катаной)
-------------------------------------------------
local function CreateAnimeGirl()
    local model = Instance.new("Model")
    model.Name = "AnimeGirl"

    local head = CreatePart({
        Name = "Head",
        Shape = Enum.PartType.Ball,
        Size = Vector3.new(1.15, 1.15, 1.15),
        Color = Color3.fromRGB(255, 224, 196),
        CFrame = CFrame.new(0, 5, 0)
    })
    head.Parent = model

    -- Глаза
    local leftEye = CreatePart({
        Name = "LeftEye",
        Shape = Enum.PartType.Ball,
        Size = Vector3.new(0.26, 0.33, 0.1),
        Color = Color3.fromRGB(70, 170, 255),
        CFrame = head.CFrame * CFrame.new(-0.27, 0.08, -0.5)
    })
    leftEye.Parent = model
    Weld(head, leftEye)

    local rightEye = CreatePart({
        Name = "RightEye",
        Shape = Enum.PartType.Ball,
        Size = Vector3.new(0.26, 0.33, 0.1),
        Color = Color3.fromRGB(70, 170, 255),
        CFrame = head.CFrame * CFrame.new(0.27, 0.08, -0.5)
    })
    rightEye.Parent = model
    Weld(head, rightEye)

    -- Волосы
    local hair = CreatePart({
        Name = "Hair",
        Shape = Enum.PartType.Ball,
        Size = Vector3.new(1.35, 1.05, 1.35),
        Color = Color3.fromRGB(255, 130, 190),
        CFrame = head.CFrame * CFrame.new(0, 0.32, 0.08)
    })
    hair.Parent = model
    Weld(head, hair)

    local hairL = CreatePart({
        Name = "HairL",
        Size = Vector3.new(0.32, 1.4, 0.32),
        Color = Color3.fromRGB(255, 130, 190),
        CFrame = head.CFrame * CFrame.new(-0.7, -0.3, 0.1)
    })
    hairL.Parent = model
    Weld(head, hairL)

    local hairR = CreatePart({
        Name = "HairR",
        Size = Vector3.new(0.32, 1.4, 0.32),
        Color = Color3.fromRGB(255, 130, 190),
        CFrame = head.CFrame * CFrame.new(0.7, -0.3, 0.1)
    })
    hairR.Parent = model
    Weld(head, hairR)

    -- Тело
    local torso = CreatePart({
        Name = "Torso",
        Size = Vector3.new(1.15, 1.3, 0.52),
        Color = Color3.fromRGB(255, 155, 200),
        CFrame = head.CFrame * CFrame.new(0, -1.35, 0)
    })
    torso.Parent = model
    Weld(head, torso)

    local leftArm = CreatePart({
        Name = "LeftArm",
        Size = Vector3.new(0.37, 1.2, 0.37),
        Color = Color3.fromRGB(255, 224, 196),
        CFrame = torso.CFrame * CFrame.new(-0.82, 0.05, 0)
    })
    leftArm.Parent = model
    Weld(torso, leftArm)

    local rightArm = CreatePart({
        Name = "RightArm",
        Size = Vector3.new(0.37, 1.2, 0.37),
        Color = Color3.fromRGB(255, 224, 196),
        CFrame = torso.CFrame * CFrame.new(0.82, 0.05, 0)
    })
    rightArm.Parent = model
    Weld(torso, rightArm)

    local leftLeg = CreatePart({
        Name = "LeftLeg",
        Size = Vector3.new(0.4, 1.35, 0.4),
        Color = Color3.fromRGB(255, 224, 196),
        CFrame = torso.CFrame * CFrame.new(-0.3, -1.35, 0)
    })
    leftLeg.Parent = model
    Weld(torso, leftLeg)

    local rightLeg = CreatePart({
        Name = "RightLeg",
        Size = Vector3.new(0.4, 1.35, 0.4),
        Color = Color3.fromRGB(255, 224, 196),
        CFrame = torso.CFrame * CFrame.new(0.3, -1.35, 0)
    })
    rightLeg.Parent = model
    Weld(torso, rightLeg)

    -- Катана
    local handle = CreatePart({
        Name = "KatanaHandle",
        Size = Vector3.new(0.15, 0.65, 0.15),
        Color = Color3.fromRGB(35, 35, 35),
        CFrame = rightArm.CFrame * CFrame.new(0.12, -0.65, 0)
    })
    handle.Parent = model
    Weld(rightArm, handle)

    local blade = CreatePart({
        Name = "KatanaBlade",
        Size = Vector3.new(0.09, 2.05, 0.07),
        Color = Color3.fromRGB(210, 210, 255),
        Material = Enum.Material.Metal,
        CFrame = handle.CFrame * CFrame.new(0, -1.3, 0)
    })
    blade.Parent = model
    Weld(handle, blade)

    model.PrimaryPart = head
    return model
end

-------------------------------------------------
-- 2. Anime Zelensky (жёлтые волосы, зелёный костюм, пистолет)
-------------------------------------------------
local function CreateAnimeZelensky()
    local model = Instance.new("Model")
    model.Name = "AnimeZelensky"

    local head = CreatePart({
        Name = "Head",
        Shape = Enum.PartType.Ball,
        Size = Vector3.new(1.15, 1.15, 1.15),
        Color = Color3.fromRGB(255, 224, 196),
        CFrame = CFrame.new(4, 5, 0)
    })
    head.Parent = model

    local hair = CreatePart({
        Name = "Hair",
        Shape = Enum.PartType.Ball,
        Size = Vector3.new(1.3, 0.9, 1.3),
        Color = Color3.fromRGB(255, 225, 45),
        CFrame = head.CFrame * CFrame.new(0, 0.38, 0.05)
    })
    hair.Parent = model
    Weld(head, hair)

    local torso = CreatePart({
        Name = "Torso",
        Size = Vector3.new(1.15, 1.3, 0.52),
        Color = Color3.fromRGB(30, 155, 65),
        CFrame = head.CFrame * CFrame.new(0, -1.35, 0)
    })
    torso.Parent = model
    Weld(head, torso)

    local leftArm = CreatePart({
        Name = "LeftArm",
        Size = Vector3.new(0.37, 1.2, 0.37),
        Color = Color3.fromRGB(255, 224, 196),
        CFrame = torso.CFrame * CFrame.new(-0.82, 0.05, 0)
    })
    leftArm.Parent = model
    Weld(torso, leftArm)

    local rightArm = CreatePart({
        Name = "RightArm",
        Size = Vector3.new(0.37, 1.2, 0.37),
        Color = Color3.fromRGB(255, 224, 196),
        CFrame = torso.CFrame * CFrame.new(0.82, 0.05, 0)
    })
    rightArm.Parent = model
    Weld(torso, rightArm)

    local leftLeg = CreatePart({
        Name = "LeftLeg",
        Size = Vector3.new(0.4, 1.35, 0.4),
        Color = Color3.fromRGB(35, 35, 35),
        CFrame = torso.CFrame * CFrame.new(-0.3, -1.35, 0)
    })
    leftLeg.Parent = model
    Weld(torso, leftLeg)

    local rightLeg = CreatePart({
        Name = "RightLeg",
        Size = Vector3.new(0.4, 1.35, 0.4),
        Color = Color3.fromRGB(35, 35, 35),
        CFrame = torso.CFrame * CFrame.new(0.3, -1.35, 0)
    })
    rightLeg.Parent = model
    Weld(torso, rightLeg)

    -- Пистолет
    local gun = CreatePart({
        Name = "Pistol",
        Size = Vector3.new(0.22, 0.38, 0.65),
        Color = Color3.fromRGB(25, 25, 25),
        Material = Enum.Material.Metal,
        CFrame = rightArm.CFrame * CFrame.new(0.16, -0.5, -0.28)
    })
    gun.Parent = model
    Weld(rightArm, gun)

    model.PrimaryPart = head
    return model
end

-------------------------------------------------
-- 3. Anime Putin (тёмные волосы, серый костюм, нож)
-------------------------------------------------
local function CreateAnimePutin()
    local model = Instance.new("Model")
    model.Name = "AnimePutin"

    local head = CreatePart({
        Name = "Head",
        Shape = Enum.PartType.Ball,
        Size = Vector3.new(1.15, 1.15, 1.15),
        Color = Color3.fromRGB(255, 224, 196),
        CFrame = CFrame.new(8, 5, 0)
    })
    head.Parent = model

    local hair = CreatePart({
        Name = "Hair",
        Shape = Enum.PartType.Ball,
        Size = Vector3.new(1.28, 0.82, 1.28),
        Color = Color3.fromRGB(30, 30, 35),
        CFrame = head.CFrame * CFrame.new(0, 0.36, 0.05)
    })
    hair.Parent = model
    Weld(head, hair)

    local torso = CreatePart({
        Name = "Torso",
        Size = Vector3.new(1.2, 1.35, 0.55),
        Color = Color3.fromRGB(70, 70, 85),
        CFrame = head.CFrame * CFrame.new(0, -1.38, 0)
    })
    torso.Parent = model
    Weld(head, torso)

    local leftArm = CreatePart({
        Name = "LeftArm",
        Size = Vector3.new(0.38, 1.25, 0.38),
        Color = Color3.fromRGB(255, 224, 196),
        CFrame = torso.CFrame * CFrame.new(-0.88, 0.05, 0)
    })
    leftArm.Parent = model
    Weld(torso, leftArm)

    local rightArm = CreatePart({
        Name = "RightArm",
        Size = Vector3.new(0.38, 1.25, 0.38),
        Color = Color3.fromRGB(255, 224, 196),
        CFrame = torso.CFrame * CFrame.new(0.88, 0.05, 0)
    })
    rightArm.Parent = model
    Weld(torso, rightArm)

    local leftLeg = CreatePart({
        Name = "LeftLeg",
        Size = Vector3.new(0.42, 1.4, 0.42),
        Color = Color3.fromRGB(40, 40, 50),
        CFrame = torso.CFrame * CFrame.new(-0.32, -1.4, 0)
    })
    leftLeg.Parent = model
    Weld(torso, leftLeg)

    local rightLeg = CreatePart({
        Name = "RightLeg",
        Size = Vector3.new(0.42, 1.4, 0.42),
        Color = Color3.fromRGB(40, 40, 50),
        CFrame = torso.CFrame * CFrame.new(0.32, -1.4, 0)
    })
    rightLeg.Parent = model
    Weld(torso, rightLeg)

    -- Нож
    local knife = CreatePart({
        Name = "Knife",
        Size = Vector3.new(0.1, 0.12, 0.8),
        Color = Color3.fromRGB(175, 175, 185),
        Material = Enum.Material.Metal,
        CFrame = rightArm.CFrame * CFrame.new(0.14, -0.65, -0.12)
    })
    knife.Parent = model
    Weld(rightArm, knife)

    model.PrimaryPart = head
    return model
end

-------------------------------------------------
-- 4. Minecraft Hitler (чистый блочный стиль)
-------------------------------------------------
local function CreateMinecraftHitler()
    local model = Instance.new("Model")
    model.Name = "MinecraftHitler"

    local head = CreatePart({
        Name = "Head",
        Shape = Enum.PartType.Block,
        Size = Vector3.new(1, 1, 1),
        Color = Color3.fromRGB(210, 180, 150),
        CFrame = CFrame.new(12, 5, 0)
    })
    head.Parent = model

    local hair = CreatePart({
        Name = "Hair",
        Shape = Enum.PartType.Block,
        Size = Vector3.new(1.05, 0.3, 1.05),
        Color = Color3.fromRGB(20, 20, 20),
        CFrame = head.CFrame * CFrame.new(0, 0.55, 0)
    })
    hair.Parent = model
    Weld(head, hair)

    local mustache = CreatePart({
        Name = "Mustache",
        Shape = Enum.PartType.Block,
        Size = Vector3.new(0.42, 0.11, 0.13),
        Color = Color3.fromRGB(20, 20, 20),
        CFrame = head.CFrame * CFrame.new(0, -0.17, -0.5)
    })
    mustache.Parent = model
    Weld(head, mustache)

    local body = CreatePart({
        Name = "Body",
        Shape = Enum.PartType.Block,
        Size = Vector3.new(1, 1.5, 0.5),
        Color = Color3.fromRGB(30, 30, 30),
        CFrame = head.CFrame * CFrame.new(0, -1.5, 0)
    })
    body.Parent = model
    Weld(head, body)

    local leftArm = CreatePart({
        Name = "LeftArm",
        Shape = Enum.PartType.Block,
        Size = Vector3.new(0.4, 1.5, 0.4),
        Color = Color3.fromRGB(210, 180, 150),
        CFrame = body.CFrame * CFrame.new(-0.8, 0, 0)
    })
    leftArm.Parent = model
    Weld(body, leftArm)

    local rightArm = CreatePart({
        Name = "RightArm",
        Shape = Enum.PartType.Block,
        Size = Vector3.new(0.4, 1.5, 0.4),
        Color = Color3.fromRGB(210, 180, 150),
        CFrame = body.CFrame * CFrame.new(0.8, 0, 0)
    })
    rightArm.Parent = model
    Weld(body, rightArm)

    local leftLeg = CreatePart({
        Name = "LeftLeg",
        Shape = Enum.PartType.Block,
        Size = Vector3.new(0.4, 1.5, 0.4),
        Color = Color3.fromRGB(30, 30, 30),
        CFrame = body.CFrame * CFrame.new(-0.3, -1.5, 0)
    })
    leftLeg.Parent = model
    Weld(body, leftLeg)

    local rightLeg = CreatePart({
        Name = "RightLeg",
        Shape = Enum.PartType.Block,
        Size = Vector3.new(0.4, 1.5, 0.4),
        Color = Color3.fromRGB(30, 30, 30),
        CFrame = body.CFrame * CFrame.new(0.3, -1.5, 0)
    })
    rightLeg.Parent = model
    Weld(body, rightLeg)

    model.PrimaryPart = head
    return model
end

-- Создаём и размещаем
local girl = CreateAnimeGirl()
girl.Parent = workspace

local zelensky = CreateAnimeZelensky()
zelensky.Parent = workspace

local putin = CreateAnimePutin()
putin.Parent = workspace

local hitler = CreateMinecraftHitler()
hitler.Parent = workspace

print("Все визуальные модели успешно созданы.")
