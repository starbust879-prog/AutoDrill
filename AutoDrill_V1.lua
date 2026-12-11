local Plrs,TS,SS,RS,VIM,Lighting,Cam=game:GetService("Players"),game:GetService("TweenService"),game:GetService("SoundService"),game:GetService("RunService"),game:GetService("VirtualInputManager"),game:GetService("Lighting"),workspace.CurrentCamera
local plr=Plrs.LocalPlayer
local themes={
	Red={c1=Color3.fromRGB(255,110,110),c2=Color3.fromRGB(235,20,35),c3=Color3.fromRGB(110,10,20),acc=Color3.fromRGB(255,75,75)},
	Blue={c1=Color3.fromRGB(110,200,255),c2=Color3.fromRGB(20,110,255),c3=Color3.fromRGB(10,40,120),acc=Color3.fromRGB(70,170,255)},
	Purple={c1=Color3.fromRGB(210,130,255),c2=Color3.fromRGB(145,30,245),c3=Color3.fromRGB(60,10,115),acc=Color3.fromRGB(185,95,255)},
	Green={c1=Color3.fromRGB(120,255,150),c2=Color3.fromRGB(25,215,85),c3=Color3.fromRGB(10,95,35),acc=Color3.fromRGB(75,245,120)},
	Rainbow={c1=Color3.fromRGB(255,60,60),c2=Color3.fromRGB(60,255,120),c3=Color3.fromRGB(60,130,255),acc=Color3.fromRGB(255,90,180)}
}
local curTheme=themes.Red
local grads,accTexts={},{}
local function st(o,r,sc,th) local c=Instance.new("UICorner",o);c.CornerRadius=UDim.new(0,r or 10);if sc then local s=Instance.new("UIStroke",o);s.Color=sc;s.Thickness=th or 1.5;return s end end
local function makeSeq(t)
	if t==themes.Rainbow then return ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(255,50,50)),ColorSequenceKeypoint.new(0.25,Color3.fromRGB(255,230,50)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(50,255,110)),ColorSequenceKeypoint.new(0.75,Color3.fromRGB(50,150,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(255,50,50))}) end
	return ColorSequence.new({ColorSequenceKeypoint.new(0,t.c1),ColorSequenceKeypoint.new(0.3,t.c2),ColorSequenceKeypoint.new(0.6,t.c3),ColorSequenceKeypoint.new(0.85,t.c2),ColorSequenceKeypoint.new(1,t.c1)})
end
local function applyRGB(stroke) stroke.Color=Color3.new(1,1,1);local g=Instance.new("UIGradient",stroke);g.Color=makeSeq(curTheme);table.insert(grads,g);return g end

local gui=Instance.new("ScreenGui",plr:WaitForChild("PlayerGui"));gui.Name="AutoDrill_Play_V1";gui.ResetOnSpawn=false
local snd=Instance.new("Sound",SS);snd.SoundId="rbxassetid://81398486944488";snd.Volume=1.5;snd:Play()
local sp=Instance.new("Frame",gui);sp.Size=UDim2.new(0,250,0,185);sp.Position=UDim2.new(0.5,-125,0.5,-92);sp.BackgroundColor3=Color3.fromRGB(16,13,16);sp.ClipsDescendants=true
local spGrad=applyRGB(st(sp,14,Color3.new(1,1,1),2.5))
local logoTex="rbxassetid://138554956434622"
local img=Instance.new("ImageLabel",sp);img.Size=UDim2.new(0,82,0,82);img.Position=UDim2.new(0.5,-41,0,12);img.BackgroundColor3=Color3.fromRGB(25,10,14);img.Image=logoTex;img.ScaleType=Enum.ScaleType.Crop
local imgGrad=applyRGB(st(img,12,Color3.new(1,1,1),2.4))
pcall(function() local d=game:GetObjects(logoTex)[1];if d and d:IsA("Decal") then logoTex=d.Texture;img.Image=logoTex end end)

local t1=Instance.new("TextLabel",sp);t1.Size=UDim2.new(0,145,0,24);t1.Position=UDim2.new(0.5,-85,0,102);t1.BackgroundTransparency=1;t1.Text="Titan DrillMan";t1.TextColor3=Color3.fromRGB(255,70,70);t1.Font=Enum.Font.GothamBlack;t1.TextSize=16;t1.TextXAlignment=Enum.TextXAlignment.Right
local gear=Instance.new("TextLabel",sp);gear.Size=UDim2.new(0,24,0,24);gear.Position=UDim2.new(0.5,64,0,102);gear.BackgroundTransparency=1;gear.Text="⚙️";gear.TextColor3=Color3.fromRGB(255,110,110);gear.Font=Enum.Font.GothamBlack;gear.TextSize=16
local t2=Instance.new("TextLabel",sp);t2.Size=UDim2.new(1,0,0,18);t2.Position=UDim2.new(0,0,0,126);t2.BackgroundTransparency=1;t2.Text="AutoDrill Play V1";t2.TextColor3=Color3.fromRGB(220,215,220);t2.Font=Enum.Font.GothamBold;t2.TextSize=13
local barBg=Instance.new("Frame",sp);barBg.Size=UDim2.new(0.8,0,0,6);barBg.Position=UDim2.new(0.1,0,0,156);barBg.BackgroundColor3=Color3.fromRGB(35,25,28);st(barBg,3)
local bar=Instance.new("Frame",barBg);bar.Size=UDim2.new(0,0,1,0);bar.BackgroundColor3=Color3.fromRGB(235,45,55);st(bar,3)

local rgbLoop=RS.RenderStepped:Connect(function(dt) spGrad.Rotation=(spGrad.Rotation+140*dt)%360;imgGrad.Rotation=(imgGrad.Rotation-180*dt)%360;gear.Rotation=(gear.Rotation+260*dt)%360 end)
TS:Create(bar,TweenInfo.new(3.8,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2.new(1,0,1,0)}):Play();task.wait(3.9)
TS:Create(snd,TweenInfo.new(0.5),{Volume=0}):Play();sp:TweenSizeAndPosition(UDim2.new(0,0,0,0),UDim2.new(0.5,0,0.5,0),"In","Quad",0.5,true);task.wait(0.55)
rgbLoop:Disconnect();grads={};sp:Destroy();snd:Destroy()

local cfg={Keys={Enum.KeyCode.A,Enum.KeyCode.S,Enum.KeyCode.W,Enum.KeyCode.D},Hit=22,Tap=0.05}
local seen,oppSeen,busy,on,loop,pages,tabs,cards,activeTab={},{},{},false,nil,{},{},{},"Home"
local oppNotesCount=0

local function tx(p,s,pos,t,c,f,sz,xa,isAcc) local l=Instance.new("TextLabel",p);l.Size=s;l.Position=pos;l.BackgroundTransparency=1;l.Text=t;l.TextColor3=c;l.Font=f;l.TextSize=sz;l.TextXAlignment=xa or 0;if isAcc then table.insert(accTexts,l) end;return l end
local function bt(p,s,pos,bg,t,c,f,sz,r) local b=Instance.new("TextButton",p);b.Size=s;b.Position=pos;b.BackgroundColor3=bg;b.Text=t;b.TextColor3=c;b.Font=f;b.TextSize=sz;st(b,r or 6);return b end

local miniBtn=Instance.new("ImageButton",gui);miniBtn.Size=UDim2.new(0,50,0,50);miniBtn.Position=UDim2.new(0,18,0.5,-25);miniBtn.BackgroundColor3=Color3.fromRGB(18,15,18);miniBtn.Image=logoTex;miniBtn.ScaleType=Enum.ScaleType.Crop;miniBtn.Active=true;miniBtn.Draggable=true;miniBtn.Visible=false
applyRGB(st(miniBtn,12,Color3.new(1,1,1),2.2))

local floatFps=Instance.new("Frame",gui);floatFps.Size=UDim2.new(0,115,0,34);floatFps.Position=UDim2.new(0,18,0,18);floatFps.BackgroundColor3=Color3.fromRGB(18,15,18);floatFps.Active=true;floatFps.Draggable=true;floatFps.Visible=false
applyRGB(st(floatFps,9,Color3.new(1,1,1),1.8))
local floatFpsLbl=tx(floatFps,UDim2.new(1,0,1,0),UDim2.new(0,0,0,0),"FPS: --",Color3.fromRGB(80,255,120),Enum.Font.GothamBlack,12,2)

local floatOpp=Instance.new("Frame",gui);floatOpp.Size=UDim2.new(0,155,0,34);floatOpp.Position=UDim2.new(0,142,0,18);floatOpp.BackgroundColor3=Color3.fromRGB(18,15,18);floatOpp.Active=true;floatOpp.Draggable=true;floatOpp.Visible=false
applyRGB(st(floatOpp,9,Color3.new(1,1,1),1.8))
local floatOppLbl=tx(floatOpp,UDim2.new(1,-28,1,0),UDim2.new(0,8,0,0),"Opp Notes: 0",Color3.new(1,1,1),Enum.Font.GothamBold,11.5,0)
local rstOppBtn=bt(floatOpp,UDim2.new(0,22,0,22),UDim2.new(1,-26,0.5,-11),Color3.fromRGB(45,25,28),"↺",curTheme.acc,Enum.Font.GothamBold,12,6)
rstOppBtn.MouseButton1Click:Connect(function() oppNotesCount=0;oppSeen={};floatOppLbl.Text="Opp Notes: 0" end)

local borderFrame=Instance.new("Frame",gui);borderFrame.Size=UDim2.new(0,460,0,285);borderFrame.Position=UDim2.new(0.5,-230,0.5,-142);borderFrame.BackgroundColor3=Color3.fromRGB(16,14,17);borderFrame.Active=true;borderFrame.Draggable=true;borderFrame.ClipsDescendants=true
local mainStroke=st(borderFrame,12,Color3.new(1,1,1),2.2);mainStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border;applyRGB(mainStroke)
local bgImg=Instance.new("ImageLabel",borderFrame);bgImg.Size=UDim2.new(1,0,1,0);bgImg.BackgroundTransparency=1;bgImg.Image="rbxassetid://138554956434622";bgImg.ImageTransparency=0.78;bgImg.ScaleType=Enum.ScaleType.Crop;bgImg.ZIndex=0
pcall(function() local d=game:GetObjects(bgImg.Image)[1];if d and d:IsA("Decal") then bgImg.Image=d.Texture end end)

local side=Instance.new("Frame",borderFrame);side.Size=UDim2.new(0,134,1,0);side.BackgroundColor3=Color3.fromRGB(22,18,22);side.BackgroundTransparency=0.25;side.BorderSizePixel=0;st(side,12)
local sideFix=Instance.new("Frame",side);sideFix.Size=UDim2.new(0,16,1,0);sideFix.Position=UDim2.new(1,-16,0,0);sideFix.BackgroundColor3=Color3.fromRGB(22,18,22);sideFix.BackgroundTransparency=0.25;sideFix.BorderSizePixel=0;sideFix.ZIndex=0

tx(side,UDim2.new(1,-12,0,22),UDim2.new(0,10,0,8),"AUTODRILL",curTheme.acc,Enum.Font.GothamBlack,15,0,true)
tx(side,UDim2.new(1,-12,0,14),UDim2.new(0,10,0,28),"Titan DrillMan • V1",Color3.fromRGB(160,150,155),Enum.Font.GothamSemibold,10.5)
local sBox=Instance.new("TextBox",side);sBox.Size=UDim2.new(1,-16,0,24);sBox.Position=UDim2.new(0,8,1,-30);sBox.BackgroundColor3=Color3.fromRGB(30,24,28);sBox.PlaceholderText="Search...";sBox.Text="";sBox.TextColor3=Color3.new(1,1,1);sBox.Font=Enum.Font.Gotham;sBox.TextSize=11;st(sBox,6,Color3.fromRGB(65,25,30),1)

local top=Instance.new("Frame",borderFrame);top.Size=UDim2.new(1,-134,0,38);top.Position=UDim2.new(0,134,0,0);top.BackgroundTransparency=1
local pTitle=tx(top,UDim2.new(0,130,1,0),UDim2.new(0,12,0,0),"HOME",Color3.new(1,1,1),Enum.Font.GothamBold,13)
local pill=tx(top,UDim2.new(0,58,0,20),UDim2.new(1,-124,0.5,-10),"• Idle",Color3.fromRGB(170,170,170),Enum.Font.GothamBold,10,2);pill.BackgroundTransparency=0;pill.BackgroundColor3=Color3.fromRGB(35,28,32);st(pill,10)
local minB=bt(top,UDim2.new(0,24,0,24),UDim2.new(1,-58,0.5,-12),Color3.fromRGB(35,25,28),"-",Color3.new(1,1,1),Enum.Font.GothamBold,14)
local clsB=bt(top,UDim2.new(0,24,0,24),UDim2.new(1,-30,0.5,-12),Color3.fromRGB(170,30,40),"X",Color3.new(1,1,1),Enum.Font.GothamBold,12)

local function tab(nm,ord)
	local b=bt(side,UDim2.new(1,-16,0,26),UDim2.new(0,8,0,48+ord*29),Color3.fromRGB(38,16,20),"  "..nm,Color3.fromRGB(160,150,155),Enum.Font.GothamBold,11.5,6);b.BackgroundTransparency=1;b.TextXAlignment=0
	local p=Instance.new("ScrollingFrame",borderFrame);p.Size=UDim2.new(1,-142,1,-44);p.Position=UDim2.new(0,138,0,40);p.BackgroundTransparency=1;p.ScrollBarThickness=2;p.Visible=false;p.AutomaticCanvasSize=2;p.CanvasSize=UDim2.new(0,0,0,0);Instance.new("UIListLayout",p).Padding=UDim.new(0,7)
	local pad=Instance.new("UIPadding",p);pad.PaddingLeft=UDim.new(0,4);pad.PaddingRight=UDim.new(0,6);pad.PaddingTop=UDim.new(0,4);pad.PaddingBottom=UDim.new(0,4)
	b.MouseButton1Click:Connect(function() activeTab=nm;for k,pg in pairs(pages) do pg.Visible=false;tabs[k].BackgroundTransparency=1;tabs[k].TextColor3=Color3.fromRGB(160,150,155) end;p.Visible=true;b.BackgroundTransparency=0;b.TextColor3=curTheme.acc;pTitle.Text=string.upper(nm) end)
	pages[nm]=p;tabs[nm]=b;return p
end

local pHome,pPlay,pPerf,pEsp,pScr,pRgb=tab("Home",0),tab("AutoPlay",1),tab("Performance",2),tab("ESP",3),tab("Scripts",4),tab("RGB / Theme",5)

local function addSw(p,txt,key,cb)
	local r=Instance.new("Frame",p);r.Size=UDim2.new(1,0,0,36);r.BackgroundColor3=Color3.fromRGB(25,20,24);st(r,8,Color3.fromRGB(55,22,28),1);table.insert(cards,{row=r,nm=key})
	tx(r,UDim2.new(1,-60,1,0),UDim2.new(0,10,0,0),txt,Color3.fromRGB(235,235,235),Enum.Font.GothamSemibold,11.5)
	local sw=bt(r,UDim2.new(0,40,0,20),UDim2.new(1,-48,0.5,-10),Color3.fromRGB(45,38,42),"",Color3.new(1,1,1),Enum.Font.Gotham,10,10)
	local kb=Instance.new("Frame",sw);kb.Size=UDim2.new(0,14,0,14);kb.Position=UDim2.new(0,3,0.5,-7);kb.BackgroundColor3=Color3.new(1,1,1);st(kb,7)
	local s=false;sw.MouseButton1Click:Connect(function() s=not s;TS:Create(sw,TweenInfo.new(0.18),{BackgroundColor3=s and curTheme.c2 or Color3.fromRGB(45,38,42)}):Play();TS:Create(kb,TweenInfo.new(0.18),{Position=s and UDim2.new(1,-17,0.5,-7) or UDim2.new(0,3,0.5,-7)}):Play();cb(s) end)
end

local function addBtn(p,txt,bTxt,key,cb)
	local r=Instance.new("Frame",p);r.Size=UDim2.new(1,0,0,36);r.BackgroundColor3=Color3.fromRGB(25,20,24);st(r,8,Color3.fromRGB(55,22,28),1);table.insert(cards,{row=r,nm=key})
	tx(r,UDim2.new(1,-85,1,0),UDim2.new(0,10,0,0),txt,Color3.fromRGB(235,235,235),Enum.Font.GothamSemibold,11.5)
	local b=bt(r,UDim2.new(0,68,0,24),UDim2.new(1,-76,0.5,-12),Color3.fromRGB(45,25,28),bTxt,Color3.new(1,1,1),Enum.Font.GothamBold,11,6);b.MouseButton1Click:Connect(function() cb(b) end)
end

local wc=Instance.new("Frame",pHome);wc.Size=UDim2.new(1,0,0,118);wc.BackgroundColor3=Color3.fromRGB(28,18,22);applyRGB(st(wc,9,Color3.new(1,1,1),1.4))
tx(wc,UDim2.new(1,-16,0,22),UDim2.new(0,10,0,8),"Welcome, "..plr.DisplayName.."!",curTheme.acc,Enum.Font.GothamBold,14,0,true)
local wd=tx(wc,UDim2.new(1,-20,0,78),UDim2.new(0,10,0,32),"AutoDrill V1 - New Autoplayer for Basically FNF Remix ⚙️\n• Features 100% Accuracy + Track Spam Support\n• Includes Custom Accuracy setting for stealth\n• Added Floating FPS & Opponent Note Counters",Color3.fromRGB(210,205,210),Enum.Font.Gotham,11);wd.TextYAlignment=0;wd.TextWrapped=true

local socRow=Instance.new("Frame",pHome);socRow.Size=UDim2.new(1,0,0,34);socRow.BackgroundTransparency=1
local ytBtn=bt(socRow,UDim2.new(0.5,-4,1,0),UDim2.new(0,0,0,0),Color3.fromRGB(190,25,35),"▶ YouTube",Color3.new(1,1,1),Enum.Font.GothamBold,11.5,8);st(ytBtn,8,Color3.fromRGB(255,95,95),1.2)
ytBtn.MouseButton1Click:Connect(function() pcall(function() setclipboard("https://youtube.com") end);ytBtn.Text="Link Copied!";task.wait(2);ytBtn.Text="▶ YouTube" end)

local ttBtn=bt(socRow,UDim2.new(0.5,-4,1,0),UDim2.new(0.5,4,0,0),Color3.fromRGB(26,22,28),"♪ TikTok",Color3.new(1,1,1),Enum.Font.GothamBold,11.5,8);st(ttBtn,8,Color3.fromRGB(90,235,230),1.2)
ttBtn.MouseButton1Click:Connect(function() pcall(function() setclipboard("https://tiktok.com") end);ttBtn.Text="Link Copied!";task.wait(2);ttBtn.Text="♪ TikTok" end)

local fCard=Instance.new("Frame",pPerf);fCard.Size=UDim2.new(1,0,0,52);fCard.BackgroundColor3=Color3.fromRGB(25,20,24);st(fCard,8,Color3.fromRGB(55,22,28),1);table.insert(cards,{row=fCard,nm="fps tester monitor"})
tx(fCard,UDim2.new(1,-20,0,18),UDim2.new(0,10,0,5),"FPS Tester (Real-Time)",Color3.fromRGB(180,170,175),Enum.Font.GothamBold,11)
local fpsLbl=tx(fCard,UDim2.new(1,-20,0,24),UDim2.new(0,10,0,23),"Calculating FPS...",Color3.fromRGB(80,255,120),Enum.Font.GothamBlack,14)

addSw(pPerf,"Floating FPS Counter","floating fps counter overlay",function(s) floatFps.Visible=s end)
addSw(pPerf,"Floating Opponent Notes","floating opponent notes counter fnf",function(s) floatOpp.Visible=s end)

local origShadows,origFog,savedMats=Lighting.GlobalShadows,Lighting.FogEnd,{}
addSw(pPerf,"FPS Booster (Anti-Lag)","fps booster anti lag",function(stBoost)
	pcall(function()
		if stBoost then
			settings().Rendering.QualityLevel=Enum.QualityLevel.Level01;Lighting.GlobalShadows=false;Lighting.FogEnd=9e9
			if workspace:FindFirstChildOfClass("Terrain") then workspace.Terrain.WaterReflectance=0;workspace.Terrain.WaterTransparency=0;workspace.Terrain.WaterWaveSize=0 end
			for _,eff in pairs(Lighting:GetChildren()) do if eff:IsA("PostEffect") then eff.Enabled=false end end
			for _,v in pairs(workspace:GetDescendants()) do
				if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") or v:IsA("Beam") then v.Enabled=false
				elseif v:IsA("BasePart") then if not savedMats[v] then savedMats[v]=v.Material end;v.Material=Enum.Material.SmoothPlastic;v.CastShadow=false;v.Reflectance=0
				elseif v:IsA("Decal") or v:IsA("Texture") then v.Transparency=1 end
			end
		else
			settings().Rendering.QualityLevel=Enum.QualityLevel.Automatic;Lighting.GlobalShadows=origShadows;Lighting.FogEnd=origFog
			for _,eff in pairs(Lighting:GetChildren()) do if eff:IsA("PostEffect") then eff.Enabled=true end end
			for part,mat in pairs(savedMats) do if part and part.Parent then part.Material=mat end end;savedMats={}
			for _,v in pairs(workspace:GetDescendants()) do if v:IsA("Decal") or v:IsA("Texture") then v.Transparency=0 end end
		end
	end)
end)

local hiddenParts={}
addSw(pPerf,"Ultra Potato Mode (Max FPS)","ultra potato mode max fps",function(pot)
	pcall(function()
		if pot then
			settings().Rendering.QualityLevel=Enum.QualityLevel.Level01;Lighting.GlobalShadows=false;Lighting.Brightness=1;Lighting.EnvironmentDiffuseScale=0;Lighting.EnvironmentSpecularScale=0
			for _,v in pairs(workspace:GetDescendants()) do
				if v:IsA("PointLight") or v:IsA("SpotLight") or v:IsA("SurfaceLight") or v:IsA("SurfaceGui") then v.Enabled=false
				elseif v:IsA("Accessory") then local h=v:FindFirstChild("Handle");if h and h:IsA("BasePart") and not v:IsDescendantOf(plr.Character or workspace) then hiddenParts[h]=h.Transparency;h.Transparency=1 end
				elseif v:IsA("BasePart") then v.CastShadow=false;v.Material=Enum.Material.SmoothPlastic end
			end
			for _,other in pairs(Plrs:GetPlayers()) do if other~=plr and other.Character then for _,part in pairs(other.Character:GetDescendants()) do if part:IsA("BasePart") or part:IsA("Decal") then hiddenParts[part]=part.Transparency;part.Transparency=1 end end end end
		else
			for _,v in pairs(workspace:GetDescendants()) do if v:IsA("PointLight") or v:IsA("SpotLight") or v:IsA("SurfaceLight") or v:IsA("SurfaceGui") then v.Enabled=true end end
			for part,tr in pairs(hiddenParts) do if part and part.Parent then part.Transparency=tr end end;hiddenParts={}
		end
	end)
end)
local espOn,espNames,espLines,espObjs,espLabels,espDrawings=false,false,false,{},{},{}
local function clearESP() for _,o in pairs(espObjs) do if o and o.Parent then o:Destroy() end end;espObjs={};espLabels={} end
local function clearLines() for _,ln in pairs(espDrawings) do pcall(function() ln:Remove() end) end;espDrawings={} end
local function buildESP()
	clearESP();if not espOn then return end
	for _,p in pairs(Plrs:GetPlayers()) do
		if p~=plr and p.Character then
			local hl=Instance.new("Highlight",p.Character);hl.FillColor=curTheme.c2;hl.OutlineColor=curTheme.c1;hl.FillTransparency=0.55;table.insert(espObjs,hl)
			if espNames and p.Character:FindFirstChild("Head") then
				local bg=Instance.new("BillboardGui",p.Character.Head);bg.Size=UDim2.new(0,150,0,26);bg.StudsOffset=Vector3.new(0,2.2,0);bg.AlwaysOnTop=true
				local lb=tx(bg,UDim2.new(1,0,1,0),UDim2.new(0,0,0,0),p.DisplayName,Color3.new(1,1,1),Enum.Font.GothamBold,11,2);lb.TextStrokeTransparency=0.3;table.insert(espObjs,bg);espLabels[p]=lb
			end
		end
	end
end
addSw(pEsp,"Player Highlight ESP","player highlight esp",function(s) espOn=s;buildESP() end)
addSw(pEsp,"Show Name & Distance","show player names distance esp",function(s) espNames=s;buildESP() end)
addSw(pEsp,"ESP Line (Tracers)","esp line tracers",function(s)
	espLines=s
	if not s then clearLines() else pcall(function() for _,p in pairs(Plrs:GetPlayers()) do if p~=plr then local ln=Drawing.new("Line");ln.Thickness=1.5;ln.Transparency=0.85;ln.Color=curTheme.acc;espDrawings[p]=ln end end end) end
end)
Plrs.PlayerAdded:Connect(function(p)
	p.CharacterAdded:Connect(function() task.wait(0.5);buildESP() end)
	if espLines then pcall(function() local ln=Drawing.new("Line");ln.Thickness=1.5;ln.Transparency=0.85;ln.Color=curTheme.acc;espDrawings[p]=ln end) end
end)
Plrs.PlayerRemoving:Connect(function(p) if espDrawings[p] then pcall(function() espDrawings[p]:Remove() end);espDrawings[p]=nil end end)

local function runExtScript(btn,rawUrl)
	btn.Text="Loading..."
	task.spawn(function()
		local ok,err=pcall(function()
			local src=game:HttpGet(rawUrl)
			local fn,loadErr=loadstring(src)
			assert(fn,loadErr or "Invalid Lua source")
			fn()
		end)
		btn.Text=ok and "Executed!" or "Link Error"
		if not ok then warn("[AutoDrill Script Error]: "..tostring(err)) end
		task.wait(1.8)
		if btn and btn.Parent then btn.Text="Execute" end
	end)
end

addBtn(pScr,"Infinite Yield V6","Execute","infinite yield v6 admin",function(b)
	runExtScript(b,"https://scriptblox.com/raw/Universal-Script-Infinite-Yield-238263")
end)
addBtn(pScr,"7yd7 Emotes + Animations FE","Execute","7yd7 emotes animations fe",function(b)
	runExtScript(b,"https://scriptblox.com/raw/Universal-Script-7yd7-I-Emote-Script-48024")
end)
addBtn(pScr,"Orbit Lite - Basically FNF Remix","Execute","orbit lite basically fnf remix",function(b)
	runExtScript(b,"https://scriptblox.com/raw/Basically-FNF:-Remix-AutoPlayer-Lite-9989")
end)

local function applyThemeObj(th)
	curTheme=th;rstOppBtn.TextColor3=th.acc;for _,g in pairs(grads) do if g and g.Parent then g.Color=makeSeq(th) end end;for _,l in pairs(accTexts) do if l and l.Parent then l.TextColor3=th.acc end end;if tabs[activeTab] then tabs[activeTab].TextColor3=th.acc end;if espOn then buildESP() end;for _,ln in pairs(espDrawings) do pcall(function() ln.Color=th.acc end) end
end

local cpBox=Instance.new("Frame",pRgb);cpBox.Size=UDim2.new(1,0,0,112);cpBox.BackgroundColor3=Color3.fromRGB(25,20,24);st(cpBox,8,Color3.fromRGB(55,22,28),1);table.insert(cards,{row=cpBox,nm="custom color picker rgb wheel"})
tx(cpBox,UDim2.new(1,-16,0,20),UDim2.new(0,10,0,4),"Custom Color Picker (Drag Dot)",Color3.fromRGB(220,215,220),Enum.Font.GothamBold,11)
local pad=Instance.new("TextButton",cpBox);pad.Size=UDim2.new(1,-20,0,76);pad.Position=UDim2.new(0,10,0,26);pad.BackgroundColor3=Color3.new(1,1,1);pad.Text="";pad.AutoButtonColor=false;pad.ClipsDescendants=true;st(pad,7)
local hueG=Instance.new("UIGradient",pad)
hueG.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHSV(0,1,1)),ColorSequenceKeypoint.new(0.17,Color3.fromHSV(0.17,1,1)),ColorSequenceKeypoint.new(0.33,Color3.fromHSV(0.33,1,1)),ColorSequenceKeypoint.new(0.5,Color3.fromHSV(0.5,1,1)),ColorSequenceKeypoint.new(0.67,Color3.fromHSV(0.67,1,1)),ColorSequenceKeypoint.new(0.83,Color3.fromHSV(0.83,1,1)),ColorSequenceKeypoint.new(1,Color3.fromHSV(1,1,1))})
local shade=Instance.new("Frame",pad);shade.Size=UDim2.new(1,0,1,0);shade.BackgroundColor3=Color3.new(1,1,1);shade.BorderSizePixel=0
local shG=Instance.new("UIGradient",shade);shG.Rotation=90;shG.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0.15)});shG.Color=ColorSequence.new(Color3.new(0,0,0))
local dot=Instance.new("Frame",pad);dot.Size=UDim2.new(0,14,0,14);dot.Position=UDim2.new(0,-7,0.1,-7);dot.BackgroundColor3=Color3.new(1,1,1);dot.ZIndex=3;st(dot,7,Color3.new(0,0,0),2)
local picking=false
local function pickAt(pos)
	local rx=math.clamp((pos.X-pad.AbsolutePosition.X)/pad.AbsoluteSize.X,0,1)
	local ry=math.clamp((pos.Y-pad.AbsolutePosition.Y)/pad.AbsoluteSize.Y,0,1)
	dot.Position=UDim2.new(rx,-7,ry,-7)
	local val=1-(ry*0.72) local cMain=Color3.fromHSV(rx,1,val) local cLight=Color3.fromHSV(rx,0.55,math.min(1,val+0.2)) local cDark=Color3.fromHSV(rx,1,math.max(0.15,val*0.45))
	applyThemeObj({c1=cLight,c2=cMain,c3=cDark,acc=cLight})
end
pad.InputBegan:Connect(function(inp) if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then picking=true;borderFrame.Draggable=false;pickAt(inp.Position) end end)
game:GetService("UserInputService").InputChanged:Connect(function(inp) if picking and (inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch) then pickAt(inp.Position) end end)
game:GetService("UserInputService").InputEnded:Connect(function(inp) if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then picking=false;borderFrame.Draggable=true end end)

for name,th in pairs(themes) do addBtn(pRgb,"Preset: "..name,"Apply","rgb theme color "..string.lower(name),function() applyThemeObj(th) end) end
local dRow=Instance.new("Frame",pPlay);dRow.Size=UDim2.new(1,0,0,36);dRow.BackgroundColor3=Color3.fromRGB(25,20,24);st(dRow,8,Color3.fromRGB(55,22,28),1);table.insert(cards,{row=dRow,nm="precision delay tap accuracy"})
tx(dRow,UDim2.new(1,-105,1,0),UDim2.new(0,10,0,0),"Precision / Delay",Color3.fromRGB(235,235,235),Enum.Font.GothamSemibold,11.5)
local mB=bt(dRow,UDim2.new(0,24,0,24),UDim2.new(1,-96,0.5,-12),Color3.fromRGB(45,25,28),"-",Color3.fromRGB(255,90,90),Enum.Font.GothamBold,14)
local vL=tx(dRow,UDim2.new(0,42,0,24),UDim2.new(1,-70,0.5,-12),"0.05s",Color3.new(1,1,1),Enum.Font.GothamBold,11,2)
local pB=bt(dRow,UDim2.new(0,24,0,24),UDim2.new(1,-28,0.5,-12),Color3.fromRGB(45,25,28),"+",Color3.fromRGB(255,90,90),Enum.Font.GothamBold,14)

local function findHold(f,r) local rT,rB=r.AbsolutePosition.Y-25,r.AbsolutePosition.Y+r.AbsoluteSize.Y+25;for _,c in pairs({f:FindFirstChild("Note"),f:FindFirstChild("Hold") and f.Hold:FindFirstChild("Hitbox")}) do if c then for _,it in pairs(c:GetChildren()) do if it:IsA("GuiObject") and it.Visible and (it.AbsolutePosition.Y+it.AbsoluteSize.Y)>=rT and it.AbsolutePosition.Y<=rB then return it end end end end end
local function hit(idx,f,r) if busy[idx] then return end;busy[idx]=true;task.spawn(function() local val,d,miss,hTap=cfg.Tap,0,0,0.02;if val<=0.04 then d,miss,hTap=0,0,0.012 elseif val==0.05 then d=math.random(5,22)/1000 elseif val==0.06 then d=math.random(35,65)/1000 elseif val==0.07 then d=math.random(55,95)/1000 elseif val<=0.09 then d=math.random(80,125)/1000;miss=(val==0.08) and 10 or 20 else d=math.random(115,160)/1000;miss=(val==0.10) and 35 or ((val==0.11) and 50 or 65) end;if miss>0 and math.random(1,100)<=miss then task.wait(0.12);busy[idx]=nil;return end;if d>0 then task.wait(d) end;local key=cfg.Keys[idx];VIM:SendKeyEvent(true,key,false,game);task.wait(hTap);local h=findHold(f,r);if h then local dn,mid=r.AbsolutePosition.Y>(gui.AbsoluteSize.Y/2),r.AbsolutePosition.Y+(r.AbsoluteSize.Y/2);while on and h and h.Parent and h.Visible do if (dn and h.AbsolutePosition.Y>=mid) or (not dn and (h.AbsolutePosition.Y+h.AbsoluteSize.Y)<=mid) then break end;task.wait() end end;VIM:SendKeyEvent(false,key,false,game);busy[idx]=nil end) end

addSw(pPlay,"Auto Player (Main)","auto player",function(state)
	on=state;pill.Text=on and "• Active" or "• Idle";pill.TextColor3=on and curTheme.acc or Color3.fromRGB(170,170,170)
	if on then if loop then loop:Disconnect() end;loop=RS.Heartbeat:Connect(function() if not on then return end;local m=plr.PlayerGui:FindFirstChild("Main") and plr.PlayerGui.Main:FindFirstChild("MatchFrame");local pv=plr:FindFirstChild("File") and plr.File:FindFirstChild("CurrentPlayer");local ks=(m and m.Visible and pv and pv.Value) and m:FindFirstChild((pv.Value.Name=="Player2") and "KeySync2" or "KeySync1");if not (ks and ks.Visible) then return end;local win=(cfg.Tap<=0.05) and 30 or cfg.Hit;for i=1,4 do local f=ks:FindFirstChild("Arrow"..i);local r,n=f and f:FindFirstChild("Arrow"),f and f:FindFirstChild("Notes");if r and n then for _,nt in pairs(n:GetChildren()) do if nt:IsA("GuiObject") and nt.Visible and nt.Name~="Arrow" and not seen[nt] and math.abs(nt.AbsolutePosition.Y-r.AbsolutePosition.Y)<=win then seen[nt]=true;hit(i,f,r);nt.AncestryChanged:Once(function() seen[nt]=nil end) end end end end end) elseif loop then loop:Disconnect() end
end)

local matchActive=false
local oppLoop=RS.Heartbeat:Connect(function()
	if not floatOpp.Visible then return end
	local m=plr.PlayerGui:FindFirstChild("Main") and plr.PlayerGui.Main:FindFirstChild("MatchFrame")
	local pv=plr:FindFirstChild("File") and plr.File:FindFirstChild("CurrentPlayer")
	if not (m and m.Visible and pv and pv.Value) then matchActive=false;return end
	if not matchActive then matchActive=true;oppNotesCount=0;oppSeen={};floatOppLbl.Text="Opp Notes: 0" end
	local oppKs=m:FindFirstChild((pv.Value.Name=="Player2") and "KeySync1" or "KeySync2")
	if not (oppKs and oppKs.Visible) then return end
	for i=1,4 do
		local f=oppKs:FindFirstChild("Arrow"..i)
		local n=f and f:FindFirstChild("Notes")
		if n then
			for _,nt in pairs(n:GetChildren()) do
				if nt:IsA("GuiObject") and nt.Visible and nt.Name~="Arrow" and not oppSeen[nt] then
					oppSeen[nt]=true;oppNotesCount=oppNotesCount+1;floatOppLbl.Text="Opp Notes: "..oppNotesCount
					nt.AncestryChanged:Once(function() oppSeen[nt]=nil end)
				end
			end
		end
	end
end)

local frames,lastT=0,tick()
local mainLoop=RS.RenderStepped:Connect(function(dt)
	for _,g in pairs(grads) do if g and g.Parent then g.Rotation=(g.Rotation+115*dt)%360 end end
	if espLines then
		local vp=Cam.ViewportSize
		for p,ln in pairs(espDrawings) do
			pcall(function()
				if p and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
					local pos,vis=Cam:WorldToViewportPoint(p.Character.HumanoidRootPart.Position)
					if vis then ln.From=Vector2.new(vp.X/2,vp.Y);ln.To=Vector2.new(pos.X,pos.Y);ln.Visible=true else ln.Visible=false end
				else ln.Visible=false end
			end)
		end
	end
	frames=frames+1
	if tick()-lastT>=1 then
		local fps=frames;frames=0;lastT=tick()
		local fpsCol=fps>=75 and Color3.fromRGB(80,255,120) or (fps>=45 and Color3.fromRGB(255,210,70) or Color3.fromRGB(255,75,75))
		fpsLbl.Text=fps.." FPS • "..(fps>=75 and "Excellent (90Hz)" or (fps>=45 and "Stable" or "FPS Drop"))
		fpsLbl.TextColor3=fpsCol
		floatFpsLbl.Text="FPS: "..fps
		floatFpsLbl.TextColor3=fpsCol
		if espOn and espNames and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
			local myPos=plr.Character.HumanoidRootPart.Position
			for p,lb in pairs(espLabels) do if p.Character and p.Character:FindFirstChild("HumanoidRootPart") and lb.Parent then lb.Text=p.DisplayName.." ["..math.floor((p.Character.HumanoidRootPart.Position-myPos).Magnitude).."m]" end end
		end
	end
end)

mB.MouseButton1Click:Connect(function() cfg.Tap=math.max(0.01,math.floor((cfg.Tap-0.01)*100+0.5)/100);vL.Text=string.format("%.2fs",cfg.Tap) end)
pB.MouseButton1Click:Connect(function() cfg.Tap=math.min(0.12,math.floor((cfg.Tap+0.01)*100+0.5)/100);vL.Text=string.format("%.2fs",cfg.Tap) end)
sBox:GetPropertyChangedSignal("Text"):Connect(function() local q=string.lower(sBox.Text);for _,c in pairs(cards) do c.row.Visible=(q=="" or string.find(c.nm,q)~=nil) end end)
pages["Home"].Visible=true;tabs["Home"].BackgroundTransparency=0;tabs["Home"].TextColor3=curTheme.acc;pTitle.Text="HOME"
minB.MouseButton1Click:Connect(function() borderFrame.Visible=false;miniBtn.Visible=true end)
miniBtn.MouseButton1Click:Connect(function() miniBtn.Visible=false;borderFrame.Visible=true end)
clsB.MouseButton1Click:Connect(function() on=false;clearESP();clearLines();if loop then loop:Disconnect() end;oppLoop:Disconnect();mainLoop:Disconnect();gui:Destroy() end)
