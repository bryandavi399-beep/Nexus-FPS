-- Nexus FPS Booster v1.0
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
g:Destroy()
