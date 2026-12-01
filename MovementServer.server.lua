-- Nexus v2.5: install as a Script in ServerScriptService of your own experience.
local rs=game:GetService("ReplicatedStorage")
local players=game:GetService("Players")
local run=game:GetService("RunService")
local allowedUserIds={
 -- [123456789]=true, -- Replace with your friend's numeric Roblox UserId.
} -- Experience owner is automatically authorized. For group-owned games, add your own ID too.
local function authorized(p)
 return run:IsStudio() or (game.CreatorType==Enum.CreatorType.User and p.UserId==game.CreatorId) or allowedUserIds[p.UserId]==true
end
local remote=Instance.new("RemoteEvent")
remote.Name="NexusMovement_v23"
remote.Parent=rs
local last={}
local function valid(v)
 return typeof(v)=="number" and v==v and math.abs(v)<math.huge
end
remote.OnServerEvent:Connect(function(p,s,j)
 if not authorized(p) or not valid(s) or not valid(j) then return end
 local now=os.clock()
 if last[p] and now-last[p]<.1 then return end
 last[p]=now
 local h=p.Character and p.Character:FindFirstChildOfClass("Humanoid")
 if h then
  h.WalkSpeed=math.clamp(s,16,100)
  h.UseJumpPower=true
  h.JumpPower=math.clamp(j,50,200)
 end
end)
players.PlayerRemoving:Connect(function(p) last[p]=nil end)
