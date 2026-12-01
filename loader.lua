-- Nexus FPS Booster v2.2 Mobile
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
button("NEXUS 2.2 | MOBILE   -",function() panel.Visible=false end)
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
local input=game:GetService("UserInputService")
local function slider(name,min,max,initial,callback)
 local row=Instance.new("Frame",scroll)
 row.Size=UDim2.new(1,-6,0,66)
 row.BackgroundColor3=Color3.fromRGB(30,24,48)
 round(row)
 local label=Instance.new("TextLabel",row)
 label.Size=UDim2.new(1,-20,0,28)
 label.Position=UDim2.fromOffset(10,0)
 label.BackgroundTransparency=1
 label.TextColor3=purple
 label.Font=Enum.Font.GothamBold
 label.TextSize=14
 local track=Instance.new("TextButton",row)
 track.Text=""
 track.AutoButtonColor=false
 track.Size=UDim2.new(1,-24,0,26)
 track.Position=UDim2.fromOffset(12,30)
 track.BackgroundColor3=Color3.fromRGB(55,45,78)
 round(track)
 local fill=Instance.new("Frame",track)
 fill.BackgroundColor3=purple
 round(fill)
 local function set(v)
  label.Text=name..": "..v..(studio and "" or " | Studio only")
  fill.Size=UDim2.fromScale((v-min)/(max-min),1)
  callback(v)
 end
 local dragging=nil
 local function move(x)
  local a=math.clamp((x-track.AbsolutePosition.X)/math.max(1,track.AbsoluteSize.X),0,1)
  set(math.floor(min+a*(max-min)+.5))
 end
 track.InputBegan:Connect(function(i)
  if not studio then return end
  if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
   dragging=i
   scroll.ScrollingEnabled=false
   move(i.Position.X)
  end
 end)
 local change=input.InputChanged:Connect(function(i)
  if dragging and (i==dragging or (dragging.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement)) then move(i.Position.X) end
 end)
 local finish=input.InputEnded:Connect(function(i)
  if i==dragging then dragging=nil scroll.ScrollingEnabled=true end
 end)
 g.Destroying:Connect(function() change:Disconnect() finish:Disconnect() end)
 set(initial)
 return set
end
local ss=slider("Speed",16,100,16,function(v) speed=v end)
local js=slider("Jump",50,200,50,function(v) jump=v end)
button("Apply movement | Studio",apply)
button("Reset movement",function()
 if studio then ss(16) js(50) apply() end
end)
task.spawn(optimize)
