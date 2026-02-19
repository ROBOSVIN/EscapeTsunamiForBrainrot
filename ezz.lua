local library = loadstring(game.HttpGet(game, "https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/0x"))()

local w1 = library:Window("Tsunami For Brainrot")

w1:Button(
    "Destroy Vip Walls",
    function()
        for i, v in pairs(game:GetDescendants()) do
            if v.Name == 'VIPWalls' then
                v:Destroy()
            end
        end
    end
)

w1:Button(
    "Teleport to Celestial Zone",
    function()
        local player = game.Players.LocalPlayer
        local character = player.Character or player.CharacterAdded:Wait()
        local humanoid = character:WaitForChild("Humanoid")
        local rootPart = character:WaitForChild("HumanoidRootPart")

        local flySpeed = humanoid.WalkSpeed - 130
        local autoRotate = true

        local waypoints = {
            Vector3.new(0, 200, 0),
            Vector3.new(4000, 200, 0),
            Vector3.new(4038, -4, 0)
        }

        local function startFly()
            humanoid.PlatformStand = true
            humanoid.AutoRotate = false
            
            local bg = Instance.new("BodyGyro")
            bg.P = 9e4
            bg.MaxTorque = Vector3.new(9e4, 9e4, 9e4)
            bg.CFrame = rootPart.CFrame
            bg.Parent = rootPart
            
            local bv = Instance.new("BodyVelocity")
            bv.MaxForce = Vector3.new(9e4, 9e4, 9e4)
            bv.Parent = rootPart
            
            return bg, bv
        end

        local function stopFly(bg, bv)
            if bg then bg:Destroy() end
            if bv then bv:Destroy() end
            humanoid.PlatformStand = false
            humanoid.AutoRotate = true
        end

        local function flyTo(target, bg, bv)
            local startPos = rootPart.Position
            local distance = (target - startPos).Magnitude
            local flyTime = distance / flySpeed
            local startTime = tick()
            
            repeat
                local elapsed = tick() - startTime
                bv.Velocity = (target - rootPart.Position).Unit * flySpeed
                
                if autoRotate and (target - rootPart.Position).Magnitude > 1 then
                    bg.CFrame = CFrame.lookAt(rootPart.Position, target)
                end
                
                wait()
            until (rootPart.Position - target).Magnitude < 5 or elapsed > flyTime + 2
            
            rootPart.CFrame = CFrame.new(target)
            wait(0.5)
        end

        local function autoFly()
            waypoints[1] = Vector3.new(rootPart.Position.X, 200, rootPart.Position.Z)
            
            local bg, bv = startFly()
            wait(1)
            
            for i, waypoint in ipairs(waypoints) do
                flyTo(waypoint, bg, bv)
            end
            
            stopFly(bg, bv)
        end

        autoFly()
    end
)

w1:Button(
    "Teleport to Base",
    function()
        local player = game.Players.LocalPlayer
        local character = player.Character or player.CharacterAdded:Wait()
        local humanoid = character:WaitForChild("Humanoid")
        local rootPart = character:WaitForChild("HumanoidRootPart")

        local flySpeed = humanoid.WalkSpeed - 150
        local autoRotate = true

        local waypoints = {
            Vector3.new(300, 200, 0),
            Vector3.new(300, -100, 0)
        }

        local function startFly()
            humanoid.PlatformStand = true
            humanoid.AutoRotate = false
            
            local bg = Instance.new("BodyGyro")
            bg.P = 9e4
            bg.MaxTorque = Vector3.new(9e4, 9e4, 9e4)
            bg.CFrame = rootPart.CFrame
            bg.Parent = rootPart
            
            local bv = Instance.new("BodyVelocity")
            bv.MaxForce = Vector3.new(9e4, 9e4, 9e4)
            bv.Parent = rootPart
            
            return bg, bv
        end

        local function stopFly(bg, bv)
            if bg then bg:Destroy() end
            if bv then bv:Destroy() end
            humanoid.PlatformStand = false
            humanoid.AutoRotate = true
        end

        local function climbToHeight(targetHeight, bg, bv)
            local startY = rootPart.Position.Y
            local flyTime = math.abs(targetHeight - startY) / flySpeed
            local startTime = tick()
            
            repeat
                if targetHeight > startY then
                    bv.Velocity = Vector3.new(0, flySpeed, 0)
                else
                    bv.Velocity = Vector3.new(0, -flySpeed, 0)
                end
                
                if autoRotate then
                    bg.CFrame = CFrame.lookAt(rootPart.Position, rootPart.Position + workspace.CurrentCamera.CFrame.LookVector)
                end
                
                wait()
            until math.abs(rootPart.Position.Y - targetHeight) < 5 or tick() - startTime > flyTime + 2
            
            rootPart.CFrame = CFrame.new(Vector3.new(rootPart.Position.X, targetHeight, rootPart.Position.Z))
            wait(0.5)
        end

        local function flyTo(target, bg, bv)
            local startPos = rootPart.Position
            local targetWithHeight = Vector3.new(target.X, rootPart.Position.Y, target.Z)
            local distance = (targetWithHeight - startPos).Magnitude
            local flyTime = distance / flySpeed
            local startTime = tick()
            
            repeat
                local direction = (targetWithHeight - rootPart.Position).Unit
                bv.Velocity = direction * flySpeed
                
                if autoRotate and (targetWithHeight - rootPart.Position).Magnitude > 1 then
                    bg.CFrame = CFrame.lookAt(rootPart.Position, targetWithHeight)
                end
                
                wait()
            until (rootPart.Position - targetWithHeight).Magnitude < 5 or tick() - startTime > flyTime + 2
            
            rootPart.CFrame = CFrame.new(Vector3.new(targetWithHeight.X, rootPart.Position.Y, targetWithHeight.Z))
            wait(0.5)
        end

        local function autoFly()
            local bg, bv = startFly()
            wait(1)
            
            climbToHeight(200, bg, bv)
            
            for i = 1, #waypoints - 1 do
                flyTo(waypoints[i], bg, bv)
            end
            
            flyTo(waypoints[#waypoints], bg, bv)
            stopFly(bg, bv)
        end

        autoFly()
    end
)

w1:Slider(
    "Gravity",
    "GR",
    0,
    200,
    function(value)
        game.Workspace.Gravity = value
    end,
    200
)

w1:Slider(
    "Jump Power",
    "JP",
    50,
    200,
    function(value)
        local player = game.Players.LocalPlayer
        local character = player.Character or player.CharacterAdded:Wait()
        local humanoid = character:WaitForChild("Humanoid")
        humanoid.JumpPower = value
        humanoid.UseJumpPower = true
    end,
    50
)

w1:Toggle(
    "Fly",
    "fly",
    false,
    function(toggled)
        local player = game.Players.LocalPlayer
        local character = player.Character
        local humanoid = character:FindFirstChild("Humanoid")
        local rootPart = character:FindFirstChild("HumanoidRootPart")
        
        if toggled then
            humanoid.PlatformStand = true
            humanoid.AutoRotate = false
            
            local bg = Instance.new("BodyGyro")
            bg.P = 9e4
            bg.MaxTorque = Vector3.new(9e4, 9e4, 9e4)
            bg.CFrame = rootPart.CFrame
            bg.Parent = rootPart
            
            local bv = Instance.new("BodyVelocity")
            bv.Velocity = Vector3.new(0, 0, 0)
            bv.MaxForce = Vector3.new(9e4, 9e4, 9e4)
            bv.Parent = rootPart
            
            local UIS = game:GetService("UserInputService")
            local flySpeed = humanoid.WalkSpeed + 100
            
            local function flyUpdate()
                if not toggled then return end
                
                local moveDirection = Vector3.new(0, 0, 0)
                
                if UIS:IsKeyDown(Enum.KeyCode.W) then
                    moveDirection = moveDirection + workspace.CurrentCamera.CFrame.LookVector
                end
                if UIS:IsKeyDown(Enum.KeyCode.S) then
                    moveDirection = moveDirection - workspace.CurrentCamera.CFrame.LookVector
                end
                if UIS:IsKeyDown(Enum.KeyCode.A) then
                    moveDirection = moveDirection - workspace.CurrentCamera.CFrame.RightVector
                end
                if UIS:IsKeyDown(Enum.KeyCode.D) then
                    moveDirection = moveDirection + workspace.CurrentCamera.CFrame.RightVector
                end
                if UIS:IsKeyDown(Enum.KeyCode.Space) then
                    moveDirection = moveDirection + Vector3.new(0, 1, 0)
                end
                if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
                    moveDirection = moveDirection + Vector3.new(0, -1, 0)
                end
                
                if moveDirection.Magnitude > 0 then
                    moveDirection = moveDirection.Unit * flySpeed
                end
                
                if rootPart and rootPart.Parent then
                    bv.Velocity = moveDirection
                    bg.CFrame = workspace.CurrentCamera.CFrame
                end
            end
            
            local connection = game:GetService("RunService").RenderStepped:Connect(flyUpdate)
            
            _G.flyConnection = connection
            _G.bodyGyro = bg
            _G.bodyVelocity = bv
            
        else
            if _G.flyConnection then
                _G.flyConnection:Disconnect()
                _G.flyConnection = nil
            end
            if _G.bodyGyro then
                _G.bodyGyro:Destroy()
                _G.bodyGyro = nil
            end
            if _G.bodyVelocity then
                _G.bodyVelocity:Destroy()
                _G.bodyVelocity = nil
            end
            humanoid.PlatformStand = false
            humanoid.AutoRotate = true
        end
    end
)

w1:Toggle(
    "God",
    "god",
    false,
    function(toggled)
        local player = game.Players.LocalPlayer
        local character = player.Character
        if character then
            local humanoid = character:FindFirstChild("Humanoid")
            if humanoid then
                humanoid.PlatformStand = toggled
            end
        end
    end
)

w1:Button(
    "Destroy GUI",
    function()
        for i, v in pairs(game.CoreGui:GetChildren()) do
            if v:FindFirstChild("Top") then
                v:Destroy()
            end
        end
    end
)

w1:Label("BY ROBOSVIN")
