print("[R-FX] loading...")

local R = game:GetService("RunService")
local U = game:GetService("UserInputService")
local P = game:GetService("Players")
local L = game:GetService("Lighting")
local TS = game:GetService("TweenService")
local LP = P.LocalPlayer
local par = LP:FindFirstChildOfClass("PlayerGui") or workspace

-- КОНФИГ
local c = {
    gfx=true, bright=0.28, cont=0.40, sat=0.75, tint=Color3.fromRGB(255,245,230),
    bloom=1.4, bsize=32, bthresh=0.6, sun=0.35, adens=0.28, ahaze=2.0, aglare=0.35,
    vig=true, cinema=false, cross=true,
    myLine=true, myLen=25, myW=0.25, myCol=Color3.fromRGB(0,255,140), myCol2=Color3.fromRGB(0,180,255),
    trails=true, trLen=15, trW=0.30, trCol=Color3.fromRGB(120,180,255),
    ballLine=true, ballLife=5, ballW=0.6, ballLen=30, ballCol=Color3.new(1,1,1),
    jump=true, jumpCol=Color3.fromRGB(0,255,140), jumpSize=3,
    aura=true, auraCol=Color3.fromRGB(0,255,140), auraSize=3.5,
    fps=25
}

-- 1. ЗАГРУЗКА
local lg = Instance.new("ScreenGui", par)
lg.Name="RocketLoad"; lg.ResetOnSpawn=false; lg.IgnoreGuiInset=true; lg.DisplayOrder=999
local lbg = Instance.new("Frame", lg); lbg.Size=UDim2.new(1,0,1,0); lbg.BackgroundColor3=Color3.new(0,0,0)
local lc = Instance.new("Frame", lbg); lc.Size=UDim2.new(0,300,0,110); lc.Position=UDim2.new(0.5,-150,0.5,-55); lc.BackgroundColor3=Color3.fromRGB(12,12,18)
Instance.new("UICorner", lc).CornerRadius=UDim.new(0,14)
local lt = Instance.new("TextLabel", lc); lt.Size=UDim2.new(1,-20,0,30); lt.Position=UDim2.new(0,10,0,10); lt.BackgroundTransparency=1
lt.Text="ROCKET FX ULTIMATE"; lt.TextColor3=Color3.fromRGB(0,255,140); lt.Font=Enum.Font.GothamBold; lt.TextSize=18
local lbar = Instance.new("Frame", lc); lbar.Size=UDim2.new(1,-40,0,8); lbar.Position=UDim2.new(0,20,0,60); lbar.BackgroundColor3=Color3.fromRGB(40,40,50)
Instance.new("UICorner", lbar).CornerRadius=UDim.new(1,0)
local lfill = Instance.new("Frame", lbar); lfill.Size=UDim2.new(0,0,1,0); lfill.BackgroundColor3=Color3.fromRGB(0,255,140)
Instance.new("UICorner", lfill).CornerRadius=UDim.new(1,0)
local lpct = Instance.new("TextLabel", lc); lpct.Size=UDim2.new(1,-40,0,16); lpct.Position=UDim2.new(0,20,0,74); lpct.BackgroundTransparency=1
lpct.Text="0%"; lpct.TextColor3=Color3.fromRGB(220,220,220); lpct.Font=Enum.Font.GothamBold; lpct.TextSize=12; lpct.TextXAlignment=Enum.TextXAlignment.Right

local done=false
local function closeL()
    if done then return end
    done=true
    TS:Create(lbg, TweenInfo.new(0.35), {BackgroundTransparency=1}):Play()
    TS:Create(lc, TweenInfo.new(0.35), {BackgroundTransparency=1}):Play()
    task.delay(0.4, function() pcall(function() lg:Destroy() end) end)
end
local prog=0; local conn
conn = R.RenderStepped:Connect(function(dt)
    if done then if conn then conn:Disconnect() end; return end
    prog = math.min(100, prog + dt*90)
    lfill.Size = UDim2.new(prog/100,0,1,0); lpct.Text = math.floor(prog).."%"
    if prog>=100 then if conn then conn:Disconnect() end; task.delay(0.1, closeL) end
end)
task.delay(2.5, closeL)

-- 2. LIGHTING
local function ens(cl,n) local e=L:FindFirstChild(n); if not e then e=Instance.new(cl); e.Name=n; e.Parent=L end; return e end
local CC=ens("ColorCorrectionEffect","RV_CC"); local BL=ens("BloomEffect","RV_BL"); local SR=ens("SunRaysEffect","RV_SR")
local AT=L:FindFirstChild("RV_AT") or Instance.new("Atmosphere", L); AT.Name="RV_AT"

local function applyG()
    pcall(function()
        if c.gfx then
            CC.Enabled=true; CC.Brightness=c.bright; CC.Contrast=c.cont; CC.Saturation=c.sat; CC.TintColor=c.tint
            BL.Enabled=true; BL.Intensity=c.bloom; BL.Size=c.bsize; BL.Threshold=c.bthresh
            SR.Enabled=c.sun>0; SR.Intensity=c.sun
            AT.Density=c.adens; AT.Haze=c.ahaze; AT.Glare=c.aglare
        else
            CC.Enabled=false; BL.Enabled=false; SR.Enabled=false; AT.Density=0
        end
    end)
end
applyG()

local function preset(n)
    if n=="Juicy" then c.bright=0.28; c.cont=0.45; c.sat=0.95; c.bloom=1.6; c.tint=Color3.fromRGB(255,245,225)
    elseif n=="Bright" then c.bright=0.35; c.cont=0.50; c.sat=0.80; c.bloom=1.5; c.tint=Color3.fromRGB(255,250,235)
    elseif n=="Cinema" then c.bright=0.15; c.cont=0.55; c.sat=0.55; c.bloom=1.0; c.tint=Color3.fromRGB(240,230,210)
    elseif n=="Neon" then c.bright=0.22; c.cont=0.60; c.sat=1.00; c.bloom=2.2; c.tint=Color3.fromRGB(200,220,255)
    elseif n=="Night" then c.bright=0.10; c.cont=0.40; c.sat=0.55; c.bloom=1.8; c.tint=Color3.fromRGB(180,200,255) end
    applyG()
end

-- 3. МЕНЮ
local sg = Instance.new("ScreenGui", par); sg.Name="RocketFX"; sg.ResetOnSpawn=false; sg.IgnoreGuiInset=true; sg.DisplayOrder=100
local btn = Instance.new("TextButton", sg); btn.Size=UDim2.new(0,56,0,56); btn.Position=UDim2.new(0,20,0.5,-28); btn.BackgroundColor3=Color3.fromRGB(10,10,14)
btn.Text="M"; btn.TextColor3=Color3.new(1,1,1); btn.TextScaled=true; btn.Font=Enum.Font.GothamBold; btn.Active=true; btn.Draggable=true
Instance.new("UICorner", btn).CornerRadius=UDim.new(1,0)
local bst=Instance.new("UIStroke", btn); bst.Color=Color3.fromRGB(0,255,140); bst.Thickness=2

local menu = Instance.new("Frame", sg); menu.Size=UDim2.new(0,340,0,420); menu.Position=UDim2.new(0.5,-170,0.5,-210)
menu.BackgroundColor3=Color3.fromRGB(8,8,12); menu.Visible=false; menu.Active=true
Instance.new("UICorner", menu).CornerRadius=UDim.new(0,14)
local ms=Instance.new("UIStroke", menu); ms.Color=Color3.fromRGB(0,255,140); ms.Transparency=0.6

local top=Instance.new("Frame", menu); top.Size=UDim2.new(1,0,0,36); top.BackgroundColor3=Color3.fromRGB(18,18,24); top.Active=true
Instance.new("UICorner", top).CornerRadius=UDim.new(0,14)
local tl=Instance.new("TextLabel", top); tl.Size=UDim2.new(1,-70,1,0); tl.Position=UDim2.new(0,12,0,0); tl.BackgroundTransparency=1
tl.Text="ROCKET FX ULTIMATE"; tl.TextColor3=Color3.fromRGB(0,255,140); tl.TextXAlignment=Enum.TextXAlignment.Left; tl.Font=Enum.Font.GothamBold; tl.TextSize=14
local cl=Instance.new("TextButton", top); cl.Size=UDim2.new(0,26,0,26); cl.Position=UDim2.new(1,-32,0,5); cl.BackgroundColor3=Color3.fromRGB(220,40,40)
cl.Text="X"; cl.TextColor3=Color3.new(1,1,1); cl.TextScaled=true; cl.Font=Enum.Font.GothamBold
Instance.new("UICorner", cl).CornerRadius=UDim.new(1,0)

local function tap(b,f) b.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then f() end end) end
tap(btn, function() menu.Visible = not menu.Visible end)
tap(cl, function() menu.Visible = false end)

local dr,ds,sp
top.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dr=true; ds=i.Position; sp=menu.Position end end)
U.InputChanged:Connect(function(i) if dr and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement) then local d=i.Position-ds; menu.Position=UDim2.new(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y) end end)
U.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dr=false end end)

local tabs=Instance.new("Frame", menu); tabs.Size=UDim2.new(1,-12,0,30); tabs.Position=UDim2.new(0,6,0,40); tabs.BackgroundTransparency=1
Instance.new("UIListLayout", tabs).FillDirection=Enum.FillDirection.Horizontal
local content=Instance.new("Frame", menu); content.Size=UDim2.new(1,-12,1,-76); content.Position=UDim2.new(0,6,0,74); content.BackgroundTransparency=1
local pages={}
local function switchTab(n) for k,p in pairs(pages) do p.Visible=(k==n) end end
local function mkTab(t,n)
    local b=Instance.new("TextButton", tabs); b.Size=UDim2.new(0,100,1,0); b.BackgroundColor3=Color3.fromRGB(24,24,30)
    b.Text=t; b.TextColor3=Color3.fromRGB(200,200,200); b.Font=Enum.Font.GothamBold; b.TextSize=12; b.AutoButtonColor=false
    Instance.new("UICorner", b).CornerRadius=UDim.new(0,6)
    tap(b, function() switchTab(n); for _,ch in ipairs(tabs:GetChildren()) do if ch:IsA("TextButton") then ch.BackgroundColor3=(ch.Text==t) and Color3.fromRGB(0,180,100) or Color3.fromRGB(24,24,30) end end end)
end
local function mkPage(n)
    local p=Instance.new("ScrollingFrame", content); p.Size=UDim2.new(1,0,1,0); p.BackgroundTransparency=1; p.BorderSizePixel=0
    p.ScrollBarThickness=4; p.CanvasSize=UDim2.new(0,0,0,0); p.AutomaticCanvasSize=Enum.AutomaticSize.Y; p.Visible=false
    Instance.new("UIListLayout", p).Padding=UDim.new(0,5); pages[n]=p; return p
end
local gfxPage=mkPage("gfx"); local fxPage=mkPage("fx"); local colPage=mkPage("col")
mkTab("Графика","gfx"); mkTab("Эффекты","fx"); mkTab("Цвета","col")

local function section(par,t)
    local f=Instance.new("Frame", par); f.Size=UDim2.new(1,-6,0,24); f.BackgroundTransparency=1
    local l=Instance.new("TextLabel", f); l.Size=UDim2.new(1,0,1,0); l.BackgroundTransparency=1; l.Text="▸ "..t
    l.TextColor3=Color3.fromRGB(0,255,140); l.TextXAlignment=Enum.TextXAlignment.Left; l.Font=Enum.Font.GothamBold; l.TextSize=12
end

local function toggle(par,t,d,cb)
    local b=Instance.new("TextButton", par); b.Size=UDim2.new(1,-6,0,30); b.BackgroundColor3=Color3.fromRGB(24,24,30); b.Text=""; b.AutoButtonColor=false
    Instance.new("UICorner", b).CornerRadius=UDim.new(0,6)
    local l=Instance.new("TextLabel", b); l.Size=UDim2.new(1,-45,1,0); l.Position=UDim2.new(0,10,0,0); l.BackgroundTransparency=1; l.Text=t; l.TextColor3=Color3.fromRGB(230,230,230); l.TextXAlignment=Enum.TextXAlignment.Left; l.Font=Enum.Font.Gotham; l.TextSize=12
    local dot=Instance.new("Frame", b); dot.Size=UDim2.new(0,14,0,14); dot.Position=UDim2.new(1,-22,0.5,-7); dot.BackgroundColor3=d and Color3.fromRGB(0,255,140) or Color3.fromRGB(60,60,60)
    Instance.new("UICorner", dot).CornerRadius=UDim.new(1,0)
    local s=d; tap(b, function() s=not s; dot.BackgroundColor3=s and Color3.fromRGB(0,255,140) or Color3.fromRGB(60,60,60); cb(s) end)
end

local function slider(par,t,mn,mx,d,cb,div)
    div=div or 1
    local f=Instance.new("Frame", par); f.Size=UDim2.new(1,-6,0,42); f.BackgroundColor3=Color3.fromRGB(24,24,30)
    Instance.new("UICorner", f).CornerRadius=UDim.new(0,6)
    local l=Instance.new("TextLabel", f); l.Size=UDim2.new(1,-14,0,16); l.Position=UDim2.new(0,8,0,4); l.BackgroundTransparency=1
    l.Text=t..": "..d; l.TextColor3=Color3.fromRGB(230,230,230); l.TextXAlignment=Enum.TextXAlignment.Left; l.Font=Enum.Font.Gotham; l.TextSize=11
    local tr=Instance.new("Frame", f); tr.Size=UDim2.new(1,-16,0,4); tr.Position=UDim2.new(0,8,0,28); tr.BackgroundColor3=Color3.fromRGB(60,60,60)
    Instance.new("UICorner", tr).CornerRadius=UDim.new(1,0)
    local fl=Instance.new("Frame", tr); fl.Size=UDim2.new((d-mn)/(mx-mn),0,1,0); fl.BackgroundColor3=Color3.fromRGB(0,255,140)
    Instance.new("UICorner", fl).CornerRadius=UDim.new(1,0)
    local dg=false
    local function up(i) if tr.AbsoluteSize.X==0 then return end; local r=math.clamp((i.Position.X-tr.AbsolutePosition.X)/tr.AbsoluteSize.X,0,1); local v=math.floor(mn+(mx-mn)*r); fl.Size=UDim2.new(r,0,1,0); l.Text=t..": "..(v/div); cb(v/div) end
    tr.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dg=true; up(i) end end)
    U.InputChanged:Connect(function(i) if dg and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement) then up(i) end end)
    U.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dg=false end end)
end

local function colorBtn(par,t,d,cb)
    local b=Instance.new("TextButton", par); b.Size=UDim2.new(1,-6,0,30); b.BackgroundColor3=Color3.fromRGB(24,24,30); b.Text=""; b.AutoButtonColor=false
    Instance.new("UICorner", b).CornerRadius=UDim.new(0,6)
    local l=Instance.new("TextLabel", b); l.Size=UDim2.new(1,-45,1,0); l.Position=UDim2.new(0,10,0,0); l.BackgroundTransparency=1; l.Text=t; l.TextColor3=Color3.fromRGB(230,230,230); l.TextXAlignment=Enum.TextXAlignment.Left; l.Font=Enum.Font.Gotham; l.TextSize=12
    local sw=Instance.new("Frame", b); sw.Size=UDim2.new(0,14,0,14); sw.Position=UDim2.new(1,-22,0.5,-7); sw.BackgroundColor3=d
    Instance.new("UICorner", sw).CornerRadius=UDim.new(1,0)
    local cols={Color3.fromRGB(0,255,140),Color3.fromRGB(255,80,80),Color3.fromRGB(80,160,255),Color3.fromRGB(255,220,0),Color3.fromRGB(255,0,255),Color3.new(1,1,1)}
    local idx=1; tap(b, function() idx=idx%#cols+1; sw.BackgroundColor3=cols[idx]; cb(cols[idx]) end)
end

-- Заполнение вкладок
section(gfxPage,"Пресеты")
local pr=Instance.new("Frame", gfxPage); pr.Size=UDim2.new(1,-6,0,30); pr.BackgroundTransparency=1; Instance.new("UIListLayout", pr).FillDirection=Enum.FillDirection.Horizontal
for _,n in ipairs({"Juicy","Bright","Cinema","Neon","Night"}) do
    local b=Instance.new("TextButton", pr); b.Size=UDim2.new(0,60,1,0); b.BackgroundColor3=Color3.fromRGB(30,30,38); b.Text=n; b.TextColor3=Color3.fromRGB(230,230,230); b.Font=Enum.Font.Gotham; b.TextSize=11; b.AutoButtonColor=false
    Instance.new("UICorner", b).CornerRadius=UDim.new(0,6); tap(b, function() preset(n) end)
end
section(gfxPage,"Основное")
toggle(gfxPage,"Включить эффекты",c.gfx,function(v) c.gfx=v; applyG() end)
slider(gfxPage,"Яркость",-50,100,28,function(v) c.bright=v/100; applyG() end,1)
slider(gfxPage,"Контраст",-50,100,40,function(v) c.cont=v/100; applyG() end,1)
slider(gfxPage,"Насыщенность",-100,200,75,function(v) c.sat=v/100; applyG() end,1)
slider(gfxPage,"Bloom",0,300,140,function(v) c.bloom=v/100; applyG() end,1)

section(fxPage,"Линия за мной")
toggle(fxPage,"Вкл",c.myLine,function(v) c.myLine=v end)
slider(fxPage,"Длина",5,60,25,function(v) c.myLen=v end,1)
slider(fxPage,"Толщина",1,10,2,function(v) c.myW=v/10 end,1)
section(fxPage,"Шлейфы")
toggle(fxPage,"Вкл",c.trails,function(v) c.trails=v end)
slider(fxPage,"Длина",5,30,15,function(v) c.trLen=v end,1)
section(fxPage,"Линия за мячом")
toggle(fxPage,"Вкл",c.ballLine,function(v) c.ballLine=v end)
slider(fxPage,"Время (сек)",2,10,5,function(v) c.ballLife=v end,1)
section(fxPage,"Прыжок")
toggle(fxPage,"Вкл",c.jump,function(v) c.jump=v end)
slider(fxPage,"Размер",1,10,3,function(v) c.jumpSize=v end,1)

section(colPage,"Цвета")
colorBtn(colPage,"Линия за мной",c.myCol,function(col) c.myCol=col end)
colorBtn(colPage,"Шлейфы",c.trCol,function(col) c.trCol=col end)
colorBtn(colPage,"Линия мяча",c.ballCol,function(col) c.ballCol=col end)
colorBtn(colPage,"Прыжок",c.jumpCol,function(col) c.jumpCol=col end)
colorBtn(colPage,"Аура",c.auraCol,function(col) c.auraCol=col end)

-- Виньетка и прицел
local vig=Instance.new("Frame", sg); vig.Size=UDim2.new(1,0,1,0); vig.BackgroundColor3=Color3.new(0,0,0); vig.BackgroundTransparency=0.7; vig.Active=false; vig.ZIndex=0; vig.Visible=c.vig
local cross=Instance.new("Frame", sg); cross.Size=UDim2.new(0,8,0,8); cross.Position=UDim2.new(0.5,-4,0.5,-4); cross.BackgroundColor3=c.myCol; cross.BackgroundTransparency=0.4; cross.BorderSizePixel=0; cross.ZIndex=2; cross.Visible=c.cross
Instance.new("UICorner", cross).CornerRadius=UDim.new(1,0)

-- 4. ЭФФЕКТЫ В МИРЕ
local fx=workspace:FindFirstChild("RV_FX") or Instance.new("Folder", workspace); fx.Name="RV_FX"
local myPos, mySeg={},{}
local trails={}
local ballLines={}
local lastVel=Vector3.new()
local cachedBall=nil; local bSearch=0
local wasAir=false; local auraRing=nil

local function findBall()
    if cachedBall and cachedBall.Parent and cachedBall:IsA("BasePart") then return cachedBall end
    if tick()-bSearch < 2 then return nil end
    bSearch=tick()
    for _,v in ipairs(workspace:GetDescendants()) do if v:IsA("BasePart") and v.Name:lower():find("ball") then cachedBall=v; return v end end
    return nil
end

local lastUpd=0
R.RenderStepped:Connect(function()
    if tick()-lastUpd < 1/c.fps then return end
    lastUpd=tick()
    local ch=LP.Character; local hrp=ch and ch:FindFirstChild("HumanoidRootPart"); local hum=ch and ch:FindFirstChildOfClass("Humanoid")
    if hrp and hum then
        if c.myLine then
            table.insert(myPos, hrp.Position); if #myPos>c.myLen then table.remove(myPos,1) end
            for i=1,#myPos-1 do
                local a,b=myPos[i],myPos[i+1]; local d=(b-a).Magnitude; local s=mySeg[i]
                if not s then s=Instance.new("Part"); s.Anchored=true; s.CanCollide=false; s.Material=Enum.Material.Neon; s.Color=c.myCol; s.Parent=fx; mySeg[i]=s end
                if d>0.1 then s.Size=Vector3.new(c.myW,c.myW,d+0.1); s.CFrame=CFrame.lookAt(a,b)*CFrame.new(0,0,-d/2); s.Transparency=0.2+(i/#myPos)*0.7; s.Color=c.myCol:Lerp(c.myCol2, i/#myPos) else s.Size=Vector3.new(c.myW,c.myW,0.01) end
            end
            for i=#myPos,#mySeg do if mySeg[i] then mySeg[i]:Destroy(); mySeg[i]=nil end end
        else
            for _,s in ipairs(mySeg) do s:Destroy() end; mySeg={}; myPos={}
        end
        if c.jump then
            local air = hum.FloorMaterial==Enum.Material.Air or hum.Jump
            if air and not wasAir then
                local ring=Instance.new("Part"); ring.Anchored=true; ring.CanCollide=false; ring.Material=Enum.Material.Neon; ring.Shape=Enum.PartType.Cylinder; ring.Size=Vector3.new(0.2,c.jumpSize,c.jumpSize); ring.Color=c.jumpCol; ring.Position=hrp.Position-Vector3.new(0,2.8,0); ring.Parent=fx
                TS:Create(ring, TweenInfo.new(0.5), {Size=Vector3.new(0.2,c.jumpSize*2.3,c.jumpSize*2.3), Transparency=1}):Play()
                task.delay(0.55, function() ring:Destroy() end)
            end
            wasAir=air
        end
        if c.aura then
            if not auraRing or not auraRing.Parent then auraRing=Instance.new("Part"); auraRing.Anchored=true; auraRing.CanCollide=false; auraRing.Material=Enum.Material.Neon; auraRing.Shape=Enum.PartType.Cylinder; auraRing.Transparency=0.5; auraRing.Parent=fx end
            auraRing.Size=Vector3.new(0.1,c.auraSize,c.auraSize); auraRing.Position=hrp.Position-Vector3.new(0,2.9,0); auraRing.Color=c.auraCol
        elseif auraRing then auraRing:Destroy(); auraRing=nil end
    end

    if c.trails then
        for _,p in ipairs(P:GetPlayers()) do
            if p~=LP then
                local pc=p.Character; local pr=pc and pc:FindFirstChild("HumanoidRootPart"); local ph=pc and pc:FindFirstChildOfClass("Humanoid")
                if pr and ph and ph.Health>0 then
                    if not trails[p] then trails[p]={pos={},seg={}} end
                    local ta=trails[p]; table.insert(ta.pos, pr.Position); if #ta.pos>c.trLen then table.remove(ta.pos,1) end
                    for i=1,#ta.pos-1 do
                        local a,b=ta.pos[i],ta.pos[i+1]; local d=(b-a).Magnitude; local s=ta.seg[i]
                        if not s then s=Instance.new("Part"); s.Anchored=true; s.CanCollide=false; s.Material=Enum.Material.Neon; s.Color=c.trCol; s.Parent=fx; ta.seg[i]=s end
                        if d>0.1 then s.Size=Vector3.new(c.trW,c.trW,d+0.1); s.CFrame=CFrame.lookAt(a,b)*CFrame.new(0,0,-d/2); s.Transparency=0.3+(i/#ta.pos)*0.6 else s.Size=Vector3.new(c.trW,c.trW,0.01) end
                    end
                    for i=#ta.pos,#ta.seg do if ta.seg[i] then ta.seg[i]:Destroy(); ta.seg[i]=nil end end
                elseif trails[p] then
                    for _,s in ipairs(trails[p].seg) do s:Destroy() end; trails[p]=nil
                end
            end
        end
    else
        for p,ta in pairs(trails) do for _,s in ipairs(ta.seg) do s:Destroy() end; trails[p]=nil end
    end

    if c.ballLine then
        local ball=findBall()
        if ball then
            local vel=ball.AssemblyLinearVelocity
            if vel.Magnitude>30 and (vel-lastVel).Magnitude>25 then
                local ep=ball.Position+vel.Unit*c.ballLen; local d=(ep-ball.Position).Magnitude
                if d>0.1 then
                    local s=Instance.new("Part"); s.Anchored=true; s.CanCollide=false; s.Material=Enum.Material.Neon; s.Color=c.ballCol; s.Siz
