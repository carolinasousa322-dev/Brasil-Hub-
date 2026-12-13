--[[
================================================
       BRASIL HUB v1.0 - IMPERIO BRASILEIRO
       Criador: Binho - Bernarytgamerofc
       Ajudado por: IA
       Data: 13/12/2026
       MODO: DEMONSTRACAO VISUAL
================================================
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local ENV = _G

if ENV.BrasilHubCleanup then
    pcall(ENV.BrasilHubCleanup)
end

local running = true
local connections = {}
local active = {}
local ticks = 0
local fps = 0
local fpsEnabled = false
local currentLang = "pt"
local currentTheme = 1

local Languages = {
    pt = {
        title = "Brasil Hub",
        tabs = {"Combate","Fruits","PvP","Raca","Auto Compras","Credits","Settings"},
        none = "Nenhuma demonstracao ativa",
        attack = "Ataque demonstrativo",
        fruit = "Fruta simulada",
        combo = "Combo demonstrativo",
        race = "Raca selecionada",
        creator = "Criador: Binho - Bernarytgamerofc",
        resetButton = "Desligar todas as demos",
        close = "Fechar Hub",
        language = "Idioma",
        theme = "Trocar tema",
        fps = "Mostrar FPS"
    },
    en = {
        title = "Brasil Hub",
        tabs = {"Combat","Fruits","PvP","Race","Auto Buy","Credits","Settings"},
        none = "No active demonstration",
        attack = "Demo attack",
        fruit = "Simulated fruit",
        combo = "Demo combo",
        race = "Selected race",
        creator = "Creator: Binho - Bernarytgamerofc",
        resetButton = "Disable all demos",
        close = "Close Hub",
        language = "Language",
        theme = "Change theme",
        fps = "Show FPS"
    },
    es = {
        title = "Brasil Hub",
        tabs = {"Combate","Frutas","PvP","Raza","Auto Compras","Creditos","Ajustes"},
        none = "Ninguna demostracion activa",
        attack = "Ataque de demostracion",
        fruit = "Fruta simulada",
        combo = "Combo de demostracion",
        race = "Raza seleccionada",
        creator = "Creador: Binho - Bernarytgamerofc",
        resetButton = "Desactivar todas las demos",
        close = "Cerrar Hub",
        language = "Idioma",
        theme = "Cambiar tema",
        fps = "Mostrar FPS"
    },
    jp = {
        title = "Brasil Hub",
        tabs = {"戦闘","フルーツ","PvP","種族","自動購入","クレジット","設定"},
        none = "有効なデモなし",
        attack = "攻撃デモ",
        fruit = "フルーツデモ",
        combo = "コンボデモ",
        race = "選択した種族",
        creator = "作成者: Binho - Bernarytgamerofc",
        resetButton = "すべてのデモを停止",
        close = "ハブを閉じる",
        language = "言語",
        theme = "テーマ変更",
        fps = "FPS表示"
    }
}

local function T(key)
    return Languages[currentLang][key] or Languages.pt[key] or key
end

local Themes = {
    {
        background = Color3.fromRGB(8,35,18),
        accent = Color3.fromRGB(0,156,59),
        text = Color3.fromRGB(255,255,255)
    },
    {
        background = Color3.fromRGB(8,14,40),
        accent = Color3.fromRGB(30,70,170),
        text = Color3.fromRGB(255,255,255)
    }
}

local Theme = Themes[currentTheme]

local GUI = Instance.new("ScreenGui")
GUI.Name = "BrasilHub"
GUI.ResetOnSpawn = false
GUI.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0,420,0,390)
Main.Position = UDim2.new(0.5,-210,0.5,-195)
Main.BackgroundColor3 = Theme.background
Main.BorderSizePixel = 0
Main.Parent = GUI

local function addCorner(object)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0,7)
    c.Parent = object
end

addCorner(Main)

local Header = Instance.new("TextLabel")
Header.Size = UDim2.new(1,0,0,45)
Header.BackgroundColor3 = Theme.accent
Header.Text = "👑 "..T("title").." v1.0"
Header.TextColor3 = Theme.text
Header.Font = Enum.Font.GothamBold
Header.TextSize = 17
Header.Parent = Main

local TabFrame = Instance.new("Frame")
TabFrame.Position = UDim2.new(0,5,0,50)
TabFrame.Size = UDim2.new(0,125,1,-55)
TabFrame.BackgroundTransparency = 1
TabFrame.Parent = Main

local Content = Instance.new("Frame")
Content.Position = UDim2.new(0,135,0,55)
Content.Size = UDim2.new(1,-145,1,-65)
Content.BackgroundTransparency = 1
Content.Parent = Main

local hud = Instance.new("TextLabel")
hud.Size = UDim2.new(0,260,0,130)
hud.Position = UDim2.new(0,10,0,10)
hud.BackgroundColor3 = Color3.fromRGB(5,20,12)
hud.BackgroundTransparency = 0.15
hud.TextColor3 = Color3.new(1,1,1)
hud.Font = Enum.Font.Gotham
hud.TextSize = 13
hud.TextWrapped = true
hud.TextYAlignment = Enum.TextYAlignment.Top
hud.Parent = GUI
addCorner(hud)

local function renderHUD()
    local lines = {"👑 "..T("title").." - HUD"}
    if fpsEnabled then
        table.insert(lines,"FPS: "..fps)
    end

    local count = 0
    for name in pairs(active) do
        count = count + 1
        table.insert(lines,"✓ "..name)
    end

    if count == 0 then
        table.insert(lines,T("none"))
    end

    table.insert(lines,"Ciclos: "..ticks)
    hud.Text = table.concat(lines,"\n")
end

local function demo(name)
    active[name] = not active[name] or nil
    renderHUD()
end

local function clearContent()
    for _,v in ipairs(Content:GetChildren()) do
        v:Destroy()
    end
end

local function makeButton(text,position,callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-10,0,35)
    b.Position = UDim2.new(0,5,0,position)
    b.BackgroundColor3 = Theme.accent
    b.TextColor3 = Theme.text
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.Parent = Content
    addCorner(b)
    table.insert(connections,b.Activated:Connect(callback))
    return b
end

local function makeLabel(text,position)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1,-10,0,30)
    l.Position = UDim2.new(0,5,0,position)
    l.BackgroundTransparency = 1
    l.TextColor3 = Theme.text
    l.Text = text
    l.Font = Enum.Font.Gotham
    l.TextSize = 12
    l.Parent = Content
end

local showTab
local buttons = {}
local selectedTab = 1

local function applyTheme()
    Theme = Themes[currentTheme]
    Main.BackgroundColor3 = Theme.background
    Header.BackgroundColor3 = Theme.accent
    Header.TextColor3 = Theme.text
    hud.BackgroundColor3 = Theme.background
    for _,b in ipairs(buttons) do
        b.BackgroundColor3 = Theme.accent
        b.TextColor3 = Theme.text
    end
end

local function rebuildTabs()
    for _,b in ipairs(buttons) do
        b:Destroy()
    end
    buttons = {}

    for i,name in ipairs(T("tabs")) do
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1,-5,0,38)
        b.Position = UDim2.new(0,0,0,(i-1)*42)
        b.BackgroundColor3 = Theme.accent
        b.TextColor3 = Theme.text
        b.Text = name
        b.Font = Enum.Font.GothamBold
        b.TextSize = 11
        b.Parent = TabFrame
        addCorner(b)

        table.insert(buttons,b)
        table.insert(connections,b.Activated:Connect(function()
            selectedTab = i
            showTab(i)
        end))
    end
end

showTab = function(index)
    selectedTab = index
    clearContent()

    if index == 1 then
        makeLabel("⚔️ "..T("tabs")[1],5)
        makeButton("Auto Farm (Demo)",40,function() demo("Auto Farm") end)
        makeButton("Mobs (Demo)",80,function() demo("Mobs") end)
        makeButton(T("attack"),120,function() demo(T("attack")) end)

    elseif index == 2 then
        makeLabel("🍎 "..T("tabs")[2],5)
        makeButton("Simular aparicao de fruta",40,function()
            demo(T("fruit"))
        end)
        makeButton("Girar roleta",80,function()
            local fruits = {"Kitsune","Dragon","Buddha","Dough"}
            local result = fruits[math.random(1,#fruits)]
            active["Roleta: "..result] = true
            renderHUD()
        end)

    elseif index == 3 then
        makeLabel("👊 "..T("tabs")[3].." Demo",5)
        makeButton("Modo treino",40,function()
            demo("Treino PvP")
        end)
        makeButton(T("combo"),80,function()
            demo(T("combo"))
        end)

    elseif index == 4 then
        makeLabel("👤 "..T("race"),5)
        makeButton("Mostrar raca",40,function()
            demo(T("race"))
        end)

    elseif index == 5 then
        makeLabel("🛒 "..T("tabs")[5].." Demo",5)
        makeButton("Simular compra",40,function()
            demo(T("buy"))
        end)

    elseif index == 6 then
        makeLabel("👑 Brasil Hub v1.0",5)
        makeLabel(T("creator"),40)
        makeLabel("Ajudado por: IA",75)
        makeLabel("🇧🇷 Imperio Brasileiro",110)
        makeLabel("🌐 PT / EN / ES / JP",145)

    elseif index == 7 then
        makeLabel("⚙️ "..T("tabs")[7],5)

        makeButton(T("language")..": "..currentLang,40,function()
            local order = {"pt","en","es","jp"}
            local current = 1
            for i,v in ipairs(order) do
                if v == currentLang then current = i end
            end
            currentLang = order[current % #order + 1]
            Header.Text = "👑 "..T("title").." v1.0"
            rebuildTabs()
            showTab(7)
            renderHUD()
        end)

        makeButton(T("theme"),80,function()
            currentTheme = currentTheme % 2 + 1
            applyTheme()
            showTab(7)
        end)

        makeButton(T("fps")..": "..tostring(fpsEnabled),120,function()
            fpsEnabled = not fpsEnabled
            renderHUD()
            showTab(7)
        end)

        makeButton(T("resetButton"),160,function()
            active = {}
            ticks = 0
            renderHUD()
        end)

        makeButton(T("close"),200,function()
            if ENV.BrasilHubCleanup then
                ENV.BrasilHubCleanup()
            end
        end)
    end
end

local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(0,85,0,32)
toggle.Position = UDim2.new(1,-95,1,-42)
toggle.Text = "MENU"
toggle.BackgroundColor3 = Theme.accent
toggle.TextColor3 = Theme.text
toggle.Parent = GUI
addCorner(toggle)

table.insert(connections,toggle.Activated:Connect(function()
    Main.Visible = not Main.Visible
end))

local accumulator = 0
local frameCount = 0

table.insert(connections,RunService.Heartbeat:Connect(function(dt)
    accumulator = accumulator + dt
    frameCount = frameCount + 1
    if accumulator >= 1 then
        fps = math.floor(frameCount / accumulator + 0.5)
        accumulator = 0
        frameCount = 0
        renderHUD()
    end
end))

task.spawn(function()
    while running do
        task.wait(1)
        if next(active) then
            ticks = ticks + 1
        end
        renderHUD()
    end
end)

rebuildTabs()
showTab(1)
renderHUD()

local function cleanup()
    if not running then return end
    running = false
    for _,c in ipairs(connections) do
        pcall(function() c:Disconnect() end)
    end
    if GUI then
        GUI:Destroy()
    end
    if ENV.BrasilHubCleanup == cleanup then
        ENV.BrasilHubCleanup = nil
    end
end

ENV.BrasilHubCleanup = cleanup

print("Brasil Hub v1.0 carregado!")
