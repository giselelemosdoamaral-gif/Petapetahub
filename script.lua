local plr = game.Players.LocalPlayer
local ws = game.Workspace
local run = game.RunService
local uis = game.UserInputService
local speed = 16
local noclip, fly, espKey, espPeta, invencivel, verAlmas, antiPetaPvP = false, false, false, false, false, false, false
local peta, fg, fv = nil, nil, nil
local khls, kbls, phls = {}, {}, {}

plr.CharacterAdded:Connect(function(c) c:WaitForChild("Humanoid").WalkSpeed = speed end)
function setSpeed(v) speed = v if plr.Character and plr.Character:FindFirstChild("Humanoid") then plr.Character.Humanoid.WalkSpeed = v end end

run.Stepped:Connect(function() if noclip and plr.Character then for _, v in pairs(plr.Character:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide = false end end end end)
function toggleNoclip() noclip = not noclip if not noclip and plr.Character then for _, v in pairs(plr.Character:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide = true end end end end

function startFly()
    local c = plr.Character if not c then return end local r = c:FindFirstChild("HumanoidRootPart") if not r then return end
    if fg then fg:Destroy() end if fv then fv:Destroy() end
    fg = Instance.new("BodyGyro",r) fg.P = 30000 fg.MaxTorque = Vector3.new(9e9,9e9,9e9) fg.CFrame = r.CFrame
    fv = Instance.new("BodyVelocity",r) fv.MaxForce = Vector3.new(9e9,9e9,9e9) fv.Velocity = Vector3.zero
    c.Humanoid.PlatformStand = true
    spawn(function() while fly do wait(0.01) if not r or not r.Parent then break end local cam = ws.CurrentCamera if cam then local vel = Vector3.zero local h = c:FindFirstChild("Humanoid") if h and h.MoveDirection.Magnitude > 0 then local mv = h.MoveDirection local fwd = Vector3.new(cam.CFrame.LookVector.X,0,cam.CFrame.LookVector.Z).Unit local rgt = Vector3.new(cam.CFrame.RightVector.X,0,cam.CFrame.RightVector.Z).Unit vel = (fwd * -mv.Z + rgt * mv.X) * 50 end if uis:IsKeyDown(Enum.KeyCode.Space) then vel = vel + Vector3.new(0,50,0) end if fv and fv.Parent then fv.Velocity = vel end if fg and fg.Parent then fg.CFrame = cam.CFrame end end end end)
end
function stopFly() fly = false if fg then fg:Destroy() fg = nil end if fv then fv:Destroy() fv = nil end if plr.Character and plr.Character:FindFirstChild("Humanoid") then plr.Character.Humanoid.PlatformStand = false end end
function toggleFly() fly = not fly if fly then startFly() else stopFly() end end

-- ESP PETA
function isPeta(m) 
    if not m or not m:IsA("Model") then return false end 
    local n = m.Name:lower()
    if n == "enemymodel" then return true end
    if n:find("petapeta") then return true end
    if n:find("join_motion") then return true end
    return false
end

function togglePeta() 
    espPeta = not espPeta 
    if espPeta then 
        spawn(function() 
            while espPeta do 
                local found = false 
                for _, m in pairs(ws:GetDescendants()) do 
                    if isPeta(m) then 
                        if m ~= peta then 
                            peta = m 
                            for _, h in pairs(phls) do if h and h.Parent then h:Destroy() end end 
                            phls = {} 
                            for _, p in pairs(m:GetDescendants()) do 
                                if p:IsA("BasePart") then 
                                    local hl = Instance.new("Highlight",p) 
                                    hl.FillColor = Color3.fromRGB(255,0,0) 
                                    hl.FillTransparency = 0.2 
                                    table.insert(phls,hl) 
                                end 
                            end 
                        end 
                        found = true 
                        break 
                    end 
                end 
                if not found then 
                    peta = nil 
                    for _, h in pairs(phls) do if h and h.Parent then h:Destroy() end end 
                    phls = {} 
                end 
                wait(0.3) 
            end 
        end) 
    else 
        peta = nil 
        for _, h in pairs(phls) do if h and h.Parent then h:Destroy() end end 
        phls = {} 
    end 
end

-- DESTRUIÇÃO TOTAL
function toggleInvencivel() 
    invencivel = not invencivel 
    if invencivel then 
        if peta then
            for _, obj in pairs(peta:GetDescendants()) do
                local name = obj.Name:lower()
                local class = obj.ClassName
                if name:find("hand") or name:find("elbow") then obj:Destroy() end
                if name:find("ray") or name:find("raio") then obj:Destroy() end
                if class == "Attachment" then obj:Destroy() end
                if class == "Accessory" then obj:Destroy() end
                if class == "Script" or class == "LocalScript" then obj:Destroy() end
                if class == "Bone" then obj:Destroy() end
                if class == "Highlight" then obj:Destroy() end
            end
            local root = peta:FindFirstChild("RootPart") or peta:FindFirstChild("HumanoidRootPart") or peta.PrimaryPart
            if root then root:Destroy() end
            peta:Destroy()
            peta = nil
        end
        spawn(function()
            while invencivel do
                if peta then
                    for _, obj in pairs(peta:GetDescendants()) do
                        local name = obj.Name:lower()
                        local class = obj.ClassName
                        if name:find("hand") or name:find("elbow") then obj:Destroy() end
                        if name:find("ray") or name:find("raio") then obj:Destroy() end
                        if class == "Attachment" then obj:Destroy() end
                        if class == "Accessory" then obj:Destroy() end
                        if class == "Script" or class == "LocalScript" then obj:Destroy() end
                        if class == "Bone" then obj:Destroy() end
                        if class == "Highlight" then obj:Destroy() end
                    end
                    local root = peta:FindFirstChild("RootPart") or peta:FindFirstChild("HumanoidRootPart") or peta.PrimaryPart
                    if root then root:Destroy() end
                    peta:Destroy()
                    peta = nil
                end
                wait(0.05)
            end
        end)
    end
end

-- VER ALMAS
function toggleVerAlmas()
    verAlmas = not verAlmas
    if verAlmas then
        if peta then
            local root = peta:FindFirstChild("RootPart") or peta:FindFirstChild("HumanoidRootPart") or peta.PrimaryPart
            if root then
                local petaY = root.Position.Y
                local gui = Instance.new("ScreenGui", plr.PlayerGui)
                gui.Name = "AlmasGUI"
                local frame = Instance.new("Frame", gui)
                frame.Size = UDim2.new(0, 300, 0, 300)
                frame.Position = UDim2.new(0.5, -150, 0.5, -150)
                frame.BackgroundColor3 = Color3.fromRGB(0,0,0)
                frame.BackgroundTransparency = 0.2
                frame.Active = true
                frame.Draggable = true
                local scroll = Instance.new("ScrollingFrame", frame)
                scroll.Size = UDim2.new(1, -10, 1, -40)
                scroll.Position = UDim2.new(0, 5, 0, 35)
                scroll.BackgroundTransparency = 1
                scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
                local list = Instance.new("UIListLayout", scroll)
                list.Padding = UDim.new(0, 3)
                local title = Instance.new("TextLabel", frame)
                title.Size = UDim2.new(1, 0, 0, 28)
                title.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
                title.Text = "👻 ALMAS (Y=" .. math.floor(petaY) .. ")"
                title.TextColor3 = Color3.fromRGB(255,255,255)
                title.TextSize = 12
                title.Font = Enum.Font.GothamBold
                local closeBtn = Instance.new("TextButton", frame)
                closeBtn.Size = UDim2.new(0, 50, 0, 22)
                closeBtn.Position = UDim2.new(1, -55, 0, 3)
                closeBtn.BackgroundColor3 = Color3.fromRGB(255,0,0)
                closeBtn.Text = "FECHAR"
                closeBtn.TextColor3 = Color3.fromRGB(255,255,255)
                closeBtn.TextSize = 9
                closeBtn.Font = Enum.Font.Gotham
                closeBtn.MouseButton1Click:Connect(function() gui:Destroy() verAlmas = false end)
                local count = 0
                local y = 0
                for _, obj in pairs(ws:GetDescendants()) do
                    local objY = 0
                    local objName = obj.Name
                    local objClass = obj.ClassName
                    if obj:IsA("BasePart") then objY = obj.Position.Y
                    elseif obj.Parent and obj.Parent:IsA("BasePart") then objY = obj.Parent.Position.Y end
                    if math.abs(objY - petaY) < 5 and objName ~= "" then
                        count = count + 1
                        local lbl = Instance.new("TextLabel", scroll)
                        lbl.Size = UDim2.new(1, -10, 0, 18)
                        lbl.BackgroundTransparency = 1
                        lbl.Text = count .. ": " .. objName .. " [" .. objClass .. "]"
                        lbl.TextColor3 = Color3.fromRGB(255, 255, 0)
                        lbl.TextSize = 9
                        lbl.Font = Enum.Font.Gotham
                        lbl.TextXAlignment = Enum.TextXAlignment.Left
                        y = y + 20
                    end
                end
                scroll.CanvasSize = UDim2.new(0, 0, 0, y + 10)
                local total = Instance.new("TextLabel", frame)
                total.Size = UDim2.new(1, 0, 0, 22)
                total.Position = UDim2.new(0, 0, 1, -22)
                total.BackgroundColor3 = Color3.fromRGB(40,40,40)
                total.Text = "TOTAL: " .. count .. " objetos"
                total.TextColor3 = Color3.fromRGB(255,255,0)
                total.TextSize = 10
                total.Font = Enum.Font.Gotham
            end
        end
    end
end

-- ESP CHAVES
function toggleKeys() 
    espKey = not espKey 
    if espKey then 
        local function sc() 
            for _, o in pairs(ws:GetDescendants()) do 
                if o:IsA("Model") or o:IsA("BasePart") then 
                    local n = o.Name:lower() 
                    local pn = o.Parent and o.Parent.Name:lower() or ""
                    if n:find("key") or n:find("chave") or n:find("llave") or n:find("card") or pn:find("key") or pn:find("chave") then 
                        local t = o:IsA("Model") and (o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart")) or o 
                        if t and t:IsA("BasePart") and t.Transparency < 1 and t.Parent then 
                            local ex = false 
                            for _, h in pairs(khls) do if h and h.Parent == t then ex = true break end end 
                            if not ex then 
                                local hl = Instance.new("Highlight",t) 
                                hl.FillColor = Color3.fromRGB(0,100,255) 
                                hl.FillTransparency = 0.3 
                                table.insert(khls,hl) 
                                local bg = Instance.new("BillboardGui",t) 
                                bg.Size = UDim2.new(0,100,0,30) 
                                bg.AlwaysOnTop = true 
                                bg.MaxDistance = 9999 
                                local tl = Instance.new("TextLabel",bg) 
                                tl.Size = UDim2.new(1,0,1,0) 
                                tl.BackgroundTransparency = 1 
                                tl.Text = "🔑 CHAVE"
                                tl.TextColor3 = Color3.fromRGB(50,150,255) 
                                tl.TextSize = 16 
                                tl.Font = Enum.Font.GothamBold 
                                local st = Instance.new("UIStroke",tl) 
                                st.Color = Color3.fromRGB(0,0,0) 
                                st.Thickness = 2 
                                table.insert(kbls,bg) 
                                spawn(function() while espKey and t and t.Parent do if t.Transparency >= 0.9 or not t.Parent then if hl and hl.Parent then hl:Destroy() end if bg and bg.Parent then bg:Destroy() end break end wait(0.1) end end) 
                            end 
                        end 
                    end 
                end 
            end 
        end 
        sc() 
        spawn(function() while espKey do wait(0.3) sc() end end) 
        ws.DescendantAdded:Connect(function(o) if not espKey then return end wait(0.15) sc() end) 
    else 
        for _, h in pairs(khls) do if h and h.Parent then h:Destroy() end end 
        for _, b in pairs(kbls) do if b and b.Parent then b:Destroy() end end 
        khls = {} 
        kbls = {} 
    end 
end

-- ANTI-PETA PVP
function toggleAntiPetaPvP()
    antiPetaPvP = not antiPetaPvP
    if antiPetaPvP then
        spawn(function()
            while antiPetaPvP do
                wait(0.5)
                for _, player in pairs(game.Players:GetPlayers()) do
                    if player ~= plr and player.Character then
                        local isPetaPlayer = false
                        local playerGui = player:FindFirstChild("PlayerGui")
                        if playerGui then
                            for _, guiObj in pairs(playerGui:GetDescendants()) do
                                local name = guiObj.Name
                                local text = guiObj:IsA("TextButton") and guiObj.Text or ""
                                if name:find("Found You") or name:find("Yuu to") or text:find("Found You") or text:find("Yuu to") then
                                    isPetaPlayer = true
                                    break
                                end
                            end
                        end
                        if isPetaPlayer then
                            local hrp = player.Character:FindFirstChild("HumanoidRootPart") or player.Character:FindFirstChild("RootPart")
                            if hrp then hrp.CFrame = CFrame.new(0, -200, 0) end
                        end
                    end
                end
            end
        end)
    end
end

-- GUI
local gui = Instance.new("ScreenGui",plr.PlayerGui)
local openBtn = Instance.new("TextButton",gui)
openBtn.Size = UDim2.new(0,48,0,48) openBtn.Position = UDim2.new(1,-58,0.5,-24)
openBtn.BackgroundColor3 = Color3.fromRGB(30,30,30) openBtn.BorderSizePixel = 0
openBtn.Text = "📂" openBtn.TextColor3 = Color3.fromRGB(255,255,255) openBtn.TextSize = 22 openBtn.Font = Enum.Font.GothamBold
openBtn.Active = true openBtn.Draggable = true
Instance.new("UICorner",openBtn).CornerRadius = UDim.new(1,0)
Instance.new("UIStroke",openBtn).Color = Color3.fromRGB(200,30,30)

local main = Instance.new("Frame",gui)
main.Size = UDim2.new(0,290,0,420) main.Position = UDim2.new(0.5,-145,0.5,-210)
main.BackgroundColor3 = Color3.fromRGB(18,18,18) main.BorderSizePixel = 0
main.Visible = false main.Active = true main.Draggable = true
Instance.new("UICorner",main).CornerRadius = UDim.new(0,18)
Instance.new("UIStroke",main).Color = Color3.fromRGB(200,30,30)

local topBar = Instance.new("Frame",main)
topBar.Size = UDim2.new(1,0,0,44) topBar.BackgroundColor3 = Color3.fromRGB(200,30,30) topBar.BorderSizePixel = 0
Instance.new("UICorner",topBar).CornerRadius = UDim.new(0,18)
Instance.new("UIGradient",topBar).Color = ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(220,40,40)),ColorSequenceKeypoint.new(1,Color3.fromRGB(160,10,10))})

local topTitle = Instance.new("TextLabel",topBar)
topTitle.Size = UDim2.new(1,-50,1,0) topTitle.Position = UDim2.new(0,20,0,0)
topTitle.BackgroundTransparency = 1 topTitle.Text = "🏫 PETA HUB FINAL" topTitle.TextColor3 = Color3.fromRGB(255,255,255)
topTitle.TextSize = 15 topTitle.Font = Enum.Font.GothamBold topTitle.TextXAlignment = Enum.TextXAlignment.Left

local clsBtn = Instance.new("TextButton",topBar)
clsBtn.Size = UDim2.new(0,28,0,28) clsBtn.Position = UDim2.new(1,-34,0,8)
clsBtn.BackgroundColor3 = Color3.fromRGB(255,70,70) clsBtn.BorderSizePixel = 0
clsBtn.Text = "✕" clsBtn.TextColor3 = Color3.fromRGB(255,255,255) clsBtn.TextSize = 14 clsBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner",clsBtn).CornerRadius = UDim.new(1,0)
clsBtn.MouseButton1Click:Connect(function() main.Visible = false end)

local tabFrame = Instance.new("Frame",main)
tabFrame.Size = UDim2.new(1,0,0,34) tabFrame.Position = UDim2.new(0,0,0,46) tabFrame.BackgroundColor3 = Color3.fromRGB(25,25,25) tabFrame.BorderSizePixel = 0

local tabs = {}
local function makeTab(name,icon,pos)
    local tb = Instance.new("TextButton",tabFrame)
    tb.Size = UDim2.new(0,90,0,28) tb.Position = UDim2.new(0,3+(pos*93),0,3)
    tb.BackgroundColor3 = Color3.fromRGB(45,45,45) tb.BorderSizePixel = 0
    tb.Text = icon.." "..name tb.TextColor3 = Color3.fromRGB(255,255,255) tb.TextSize = 10 tb.Font = Enum.Font.GothamBold
    Instance.new("UICorner",tb).CornerRadius = UDim.new(0,10)
    local cnt = Instance.new("ScrollingFrame",main)
    cnt.Size = UDim2.new(1,-14,1,-88) cnt.Position = UDim2.new(0,7,0,82)
    cnt.BackgroundTransparency = 1 cnt.BorderSizePixel = 0 cnt.CanvasSize = UDim2.new(0,0,0,0) cnt.ScrollBarThickness = 3 cnt.Visible = false
    Instance.new("UIListLayout",cnt).Padding = UDim.new(0,5)
    table.insert(tabs,{btn=tb,content=cnt})
    tb.MouseButton1Click:Connect(function()
        for _,t in pairs(tabs) do t.btn.BackgroundColor3 = Color3.fromRGB(45,45,45) t.content.Visible = false end
        tb.BackgroundColor3 = Color3.fromRGB(200,30,30) cnt.Visible = true
    end)
    return cnt
end

local function makeBtn(parent,text,ypos,cb)
    local bt = Instance.new("TextButton",parent)
    bt.Size = UDim2.new(1,-4,0,34) bt.Position = UDim2.new(0,2,0,ypos)
    bt.BackgroundColor3 = Color3.fromRGB(38,38,38) bt.BorderSizePixel = 0
    bt.Text = text bt.TextColor3 = Color3.fromRGB(255,255,255) bt.TextSize = 11 bt.Font = Enum.Font.Gotham
    Instance.new("UICorner",bt).CornerRadius = UDim.new(0,10)
    bt.MouseButton1Click:Connect(function() cb(bt) end)
    return bt
end

local c1 = makeTab("FUNÇÕES","⚙️",0)
makeBtn(c1,"⚡ Velocidade: OFF",0,function(b) local a=not b:GetAttribute("A") b:SetAttribute("A",a) if a then setSpeed(100) b.Text="⚡ Velocidade: ON" b.BackgroundColor3=Color3.fromRGB(0,140,0) else setSpeed(16) b.Text="⚡ Velocidade: OFF" b.BackgroundColor3=Color3.fromRGB(38,38,38) end end)
makeBtn(c1,"✈️ Fly: OFF",38,function(b) toggleFly() b:SetAttribute("A",fly) if fly then b.Text="✈️ Fly: ON" b.BackgroundColor3=Color3.fromRGB(0,100,180) else b.Text="✈️ Fly: OFF" b.BackgroundColor3=Color3.fromRGB(38,38,38) end end)
makeBtn(c1,"👻 Noclip: OFF",76,function(b) toggleNoclip() b:SetAttribute("A",noclip) if noclip then b.Text="👻 Noclip: ON" b.BackgroundColor3=Color3.fromRGB(0,140,0) else b.Text="👻 Noclip: OFF" b.BackgroundColor3=Color3.fromRGB(38,38,38) end end)
makeBtn(c1,"🔑 ESP Chaves: OFF",114,function(b) toggleKeys() b:SetAttribute("A",espKey) if espKey then b.Text="🔑 ESP Chaves: ON" b.BackgroundColor3=Color3.fromRGB(0,80,200) else b.Text="🔑 ESP Chaves: OFF" b.BackgroundColor3=Color3.fromRGB(38,38,38) end end)
makeBtn(c1,"👹 ESP Peta: OFF",152,function(b) togglePeta() b:SetAttribute("A",espPeta) if espPeta then b.Text="👹 ESP Peta: ON" b.BackgroundColor3=Color3.fromRGB(180,0,0) else b.Text="👹 ESP Peta: OFF" b.BackgroundColor3=Color3.fromRGB(38,38,38) end end)
makeBtn(c1,"💀 Destroi TUDO: OFF",190,function(b) toggleInvencivel() b:SetAttribute("A",invencivel) if invencivel then b.Text="💀 Destroi TUDO: ON" b.BackgroundColor3=Color3.fromRGB(150,0,0) else b.Text="💀 Destroi TUDO: OFF" b.BackgroundColor3=Color3.fromRGB(38,38,38) end end)
makeBtn(c1,"👻 Ver Almas: OFF",228,function(b) toggle
