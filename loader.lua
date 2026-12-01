-- Nexus FPS Booster v2.4 Mobile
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
button("NEXUS 2.4 | MOBILE   -",function() panel.Visible=false end)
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
local rs=game:GetService("ReplicatedStorage")
local speed,jump=16,50
local info
local function apply()
 local remote=rs:FindFirstChild("NexusMovement_v23")
 if remote and remote:IsA("RemoteEvent") then
  remote:FireServer(speed,jump)
  if info then info.Text="Movement | Automatic" end
 elseif studio then
  local h=p.Character and p.Character:FindFirstChildOfClass("Humanoid")
  if h then h.WalkSpeed=speed h.UseJumpPower=true h.JumpPower=jump end
 else
  if info then info.Text="Movement | Game not enabled" end
 end
end
local pending=false
local alive=true
g.Destroying:Connect(function() alive=false end)
local function queueApply()
 if pending or not alive then return end
 pending=true
 task.delay(.15,function()
  pending=false
  if alive then apply() end
 end)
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
 fill.Active=false
 round(fill)
 local thumb=Instance.new("Frame",track)
 thumb.Size=UDim2.fromOffset(24,24)
 thumb.AnchorPoint=Vector2.new(.5,.5)
 thumb.BackgroundColor3=Color3.fromRGB(245,235,255)
 thumb.Active=false
 round(thumb,12)
 local function set(v)
  label.Text=name..": "..v
  fill.Size=UDim2.fromScale((v-min)/(max-min),1)
  thumb.Position=UDim2.new((v-min)/(max-min),0,.5,0)
  callback(v)
 end
 local dragging=nil
 local function move(x)
  local a=math.clamp((x-track.AbsolutePosition.X)/math.max(1,track.AbsoluteSize.X),0,1)
  set(math.floor(min+a*(max-min)+.5))
  queueApply()
 end
 track.InputBegan:Connect(function(i)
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
  if i==dragging or (dragging and dragging.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseButton1) then dragging=nil scroll.ScrollingEnabled=true queueApply() end
 end)
 g.Destroying:Connect(function() change:Disconnect() finish:Disconnect() end)
 set(initial)
 return set
end
local ss=slider("Speed",16,100,16,function(v) speed=v end)
local js=slider("Jump",50,200,50,function(v) jump=v end)
info=Instance.new("TextLabel",scroll)
info.Size=UDim2.new(1,-6,0,26)
info.BackgroundTransparency=1
info.TextColor3=purple
info.TextSize=12
info.Text="Movement | Automatic"
button("Reset movement",function()
 ss(16) js(50) queueApply()
end)
if not studio and not rs:FindFirstChild("NexusMovement_v23") then
 info.Text="Movement | Game not enabled"
end
task.spawn(optimize)
