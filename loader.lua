-- Nexus FPS Booster v2.1 Mobile
local p=game:GetService("Players").LocalPlayer
local l=game:GetService("Lighting")
local pg=p:WaitForChild("PlayerGui")
local old=pg:FindFirstChild("NexusBooster")
if old then old:Destroy() end
local g=Instance.new("ScreenGui",pg)
g.Name="NexusBooster"
g.ResetOnSpawn=false
g.DisplayOrder=100
local purple=Color3.fromRGB(190,150,255)
local function round(o,n)
 Instance.new("UICorner",o).CornerRadius=UDim.new(0,n or 12)
end
local panel=Instance.new("Frame",g)
panel.AnchorPoint=Vector2.new(.5,.5)
panel.Position=UDim2.fromScale(.5,.5)
panel.Size=UDim2.fromScale(.85,.85)
panel.BackgroundColor3=Color3.fromRGB(15,15,25)
round(panel)
local limit=Instance.new("UISizeConstraint",panel)
limit.MaxSize=Vector2.new(330,310)
local stroke=Instance.new("UIStroke",panel)
stroke.Color=purple
local scroll=Instance.new("ScrollingFrame",panel)
scroll.Size=UDim2.new(1,-16,1,-16)
scroll.Position=UDim2.fromOffset(8,8)
scroll.BackgroundTransparency=1
scroll.BorderSizePixel=0
scroll.ScrollBarThickness=4
scroll.AutomaticCanvasSize=Enum.AutomaticSize.Y
scroll.CanvasSize=UDim2.new()
local layout=Instance.new("UIListLayout",scroll)
layout.Padding=UDim.new(0,6)
local function button(txt,fn)
 local b=Instance.new("TextButton",scroll)
 b.Size=UDim2.new(1,-6,0,46)
 b.BackgroundColor3=Color3.fromRGB(43,32,70)
 b.TextColor3=purple
 b.Font=Enum.Font.GothamBold
 b.TextSize=15
 b.Text=txt
 round(b)
 b.Activated:Connect(fn)
 return b
end
local toggle=Instance.new("TextButton",g)
toggle.Size=UDim2.fromOffset(88,44)
toggle.AnchorPoint=Vector2.new(1,0)
toggle.Position=UDim2.new(1,-12,0,12)
toggle.Text="NEXUS"
toggle.BackgroundColor3=Color3.fromRGB(43,32,70)
toggle.TextColor3=purple
round(toggle)
toggle.Activated:Connect(function() panel.Visible=not panel.Visible end)
button("NEXUS 2.1 | MOBILE   -",function() panel.Visible=false end)
local status
local busy=false
local function optimize()
 if busy then return end
 busy=true
 status.Text="Optimizing..."
 pcall(function() l.GlobalShadows=false end)
 local a=workspace:GetDescendants()
 for _,v in ipairs(l:GetDescendants()) do table.insert(a,v) end
 for i,v in ipairs(a) do
  pcall(function()
   if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") or v:IsA("PostEffect") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then v.Enabled=false
   elseif v:IsA("BasePart") then v.CastShadow=false v.Reflectance=0 end
  end)
  if i%200==0 then status.Text="Optimizing "..math.floor(i/#a*100).."%" task.wait() end
 end
 status.Text="Optimized | Tap to reapply"
 busy=false
end
status=button("FPS Booster",optimize)
local studio=game:GetService("RunService"):IsStudio()
local speed,jump=16,50
local function apply()
 if not studio then return end
 local h=p.Character and p.Character:FindFirstChildOfClass("Humanoid")
 if h then h.WalkSpeed=speed h.UseJumpPower=true h.JumpPower=jump end
end
local sb,jb
sb=button(studio and "Speed: 16 | +8" or "Speed | Studio only",function()
 if studio then speed=speed>=96 and 16 or speed+8 sb.Text="Speed: "..speed.." | +8" apply() end
end)
jb=button(studio and "Jump: 50 | +25" or "Jump | Studio only",function()
 if studio then jump=jump>=200 and 50 or jump+25 jb.Text="Jump: "..jump.." | +25" apply() end
end)
button("Reset movement",function()
 if studio then speed,jump=16,50 sb.Text="Speed: 16 | +8" jb.Text="Jump: 50 | +25" apply() end
end)
task.spawn(optimize)
