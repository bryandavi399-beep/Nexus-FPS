-- Nexus FPS Booster v2.0
local p=game:GetService("Players").LocalPlayer
local l=game:GetService("Lighting")
local t=game:GetService("TweenService")
local g=Instance.new("ScreenGui",p:WaitForChild("PlayerGui"))
g.Name="NexusBooster"
local f=Instance.new("TextLabel",g)
f.Size=UDim2.fromOffset(280,100)
f.Position=UDim2.fromScale(.5,.5)
f.AnchorPoint=Vector2.new(.5,.5)
f.BackgroundColor3=Color3.fromRGB(15,15,25)
f.TextColor3=Color3.fromRGB(170,120,255)
f.Font=Enum.Font.GothamBold
f.TextSize=18
f.Text="NEXUS | Loading..."
Instance.new("UICorner",f).CornerRadius=UDim.new(0,12)
local b=Instance.new("Frame",f)
b.Position=UDim2.fromScale(0,.92)
b.Size=UDim2.fromScale(0,.08)
b.BackgroundColor3=f.TextColor3
b.BorderSizePixel=0
pcall(function() l.GlobalShadows=false end)
local a=workspace:GetDescendants()
for _,v in ipairs(l:GetDescendants()) do table.insert(a,v) end
for i,v in ipairs(a) do
    pcall(function()
        if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") or v:IsA("PostEffect") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then
            v.Enabled=false
        elseif v:IsA("BasePart") then
            v.CastShadow=false
            v.Reflectance=0
        end
    end)
    if i%200==0 then
        f.Text="NEXUS | "..math.floor(i/#a*100).."%"
        b.Size=UDim2.fromScale(i/#a,.08)
        task.wait()
    end
end
b.Size=UDim2.fromScale(1,.08)
f.Text="NEXUS | Optimized!"
f.TextColor3=Color3.fromRGB(80,255,150)
task.wait(2)
t:Create(f,TweenInfo.new(.5),{Position=UDim2.fromScale(.5,1.3)}):Play()
task.wait(.6)
f:Destroy()
g.ResetOnSpawn=false
local panel=Instance.new("Frame",g)
panel.Size=UDim2.fromOffset(290,250)
panel.Position=UDim2.fromScale(.5,.5)
panel.AnchorPoint=Vector2.new(.5,.5)
panel.BackgroundColor3=Color3.fromRGB(15,15,25)
Instance.new("UICorner",panel).CornerRadius=UDim.new(0,14)
local function button(parent,txt,y,fn)
 local b=Instance.new("TextButton",parent)
 b.Size=UDim2.new(1,-20,0,38)
 b.Position=UDim2.fromOffset(10,y)
 b.BackgroundColor3=Color3.fromRGB(43,32,70)
 b.TextColor3=Color3.fromRGB(200,175,255)
 b.Font=Enum.Font.GothamBold
 b.TextSize=14
 b.Text=txt
 Instance.new("UICorner",b)
 b.Activated:Connect(fn)
 return b
end
local toggle=Instance.new("TextButton",g)
toggle.Size=UDim2.fromOffset(85,36)
toggle.Position=UDim2.fromOffset(12,80)
toggle.Text="NEXUS"
toggle.BackgroundColor3=Color3.fromRGB(43,32,70)
toggle.TextColor3=Color3.fromRGB(200,175,255)
Instance.new("UICorner",toggle)
toggle.Activated:Connect(function() panel.Visible=not panel.Visible end)
button(panel,"NEXUS V2.0 | Minimize",10,function() panel.Visible=false end)
button(panel,"FPS Booster | Apply again",58,function()
 for _,v in ipairs(workspace:GetDescendants()) do
  pcall(function()
   if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") then v.Enabled=false
   elseif v:IsA("BasePart") then v.CastShadow=false v.Reflectance=0 end
  end)
 end
end)
local studio=game:GetService("RunService"):IsStudio()
local speed,jump=16,50
local function apply()
 if not studio then return end
 local h=p.Character and p.Character:FindFirstChildOfClass("Humanoid")
 if h then h.WalkSpeed=speed h.UseJumpPower=true h.JumpPower=jump end
end
local sb,jb
sb=button(panel,studio and "Speed: 16 | Tap +8" or "Speed | Studio only",106,function()
 if studio then speed=speed>=96 and 16 or speed+8 sb.Text="Speed: "..speed.." | Tap +8" apply() end
end)
jb=button(panel,studio and "Jump: 50 | Tap +25" or "Jump | Studio only",154,function()
 if studio then jump=jump>=200 and 50 or jump+25 jb.Text="Jump: "..jump.." | Tap +25" apply() end
end)
button(panel,"Reset movement",202,function()
 if studio then speed,jump=16,50 sb.Text="Speed: 16 | Tap +8" jb.Text="Jump: 50 | Tap +25" apply() end
end)
