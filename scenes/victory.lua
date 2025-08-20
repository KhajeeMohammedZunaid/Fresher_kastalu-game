local victory = {}
local audioManager = require("systems.audioManager")

function victory:load(onComplete)
    print("🎉 Loading victory scene")
    
    -- Store callback for when victory is acknowledged
    self.onComplete = onComplete
    
    -- Load background and fonts
    self.bg = love.graphics.newImage("assets/images/background/boss.png")
    self.titleFont = love.graphics.newFont("assets/fonts/pixel.ttf", 24)
    self.textFont = love.graphics.newFont("assets/fonts/pixel.ttf", 16)
    self.buttonFont = love.graphics.newFont("assets/fonts/pixel.ttf", 12)
    
    -- Load CEO transformation image (using player image as CEO now)
    self.ceoImage = love.graphics.newImage("assets/images/characters/player/player.png")
    
    -- Victory text content
    self.victoryTexts = {
        "🎉 CONGRATULATIONS! 🎉",
        "",
        "You have defeated the CEO of Doom!",
        "Your corporate journey is complete!",
        "",
        "From humble beginnings to the corner office,",
        "you've climbed every rung of the ladder.",
        "",
        "You are now the CEO!",
        "Your dream job has been secured!",
        "",
        "The corporate kingdom is yours to rule.",
        "May your meetings be short and",
        "your coffee always be strong!"
    }
    
    -- Animation variables
    self.textAlpha = 0
    self.imageScale = 0.5
    self.imageTargetScale = 1.0
    self.animationTimer = 0
    self.showContinueText = false
    
    -- Play victory music
    audioManager.play("level-up")
    
    -- Start text fade-in animation
    self.fadeInComplete = false
end

function victory:update(dt)
    self.animationTimer = self.animationTimer + dt
    
    -- Fade in text
    if not self.fadeInComplete then
        self.textAlpha = math.min(1, self.textAlpha + dt * 2)
        if self.textAlpha >= 1 then
            self.fadeInComplete = true
        end
    end
    
    -- Scale CEO image
    if self.imageScale < self.imageTargetScale then
        self.imageScale = math.min(self.imageTargetScale, self.imageScale + dt * 1.5)
    end
    
    -- Show continue text after animation
    if self.animationTimer > 3 then
        self.showContinueText = true
    end
end

function victory:draw()
    local w, h = love.graphics.getWidth(), love.graphics.getHeight()
    
    -- Draw background
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.draw(self.bg, 0, 0, 0, w / self.bg:getWidth(), h / self.bg:getHeight())
    
    -- Add dark overlay for better text visibility
    love.graphics.setColor(0, 0, 0, 0.6)
    love.graphics.rectangle("fill", 0, 0, w, h)
    
    -- Draw CEO character image (transformed player)
    love.graphics.setColor(1, 1, 1, self.textAlpha)
    local ceoX = w * 0.75 - (self.ceoImage:getWidth() * self.imageScale) / 2
    local ceoY = h * 0.5 - (self.ceoImage:getHeight() * self.imageScale) / 2
    love.graphics.draw(self.ceoImage, ceoX, ceoY, 0, self.imageScale, self.imageScale)
    
    -- Draw CEO title under the image
    love.graphics.setFont(self.textFont)
    love.graphics.setColor(1, 1, 0.2, self.textAlpha) -- Gold color for CEO title
    love.graphics.printf("👑 CEO 👑", ceoX - 50, ceoY + self.ceoImage:getHeight() * self.imageScale + 10, 100 + self.ceoImage:getWidth() * self.imageScale, "center")
    
    -- Draw victory text
    love.graphics.setColor(1, 1, 1, self.textAlpha)
    local textStartY = 50
    local lineHeight = 25
    
    for i, text in ipairs(self.victoryTexts) do
        local y = textStartY + (i - 1) * lineHeight
        
        if text == "🎉 CONGRATULATIONS! 🎉" then
            love.graphics.setFont(self.titleFont)
            love.graphics.setColor(1, 1, 0.2, self.textAlpha) -- Gold color for title
            love.graphics.printf(text, 0, y, w * 0.6, "center")
            love.graphics.setFont(self.textFont)
            love.graphics.setColor(1, 1, 1, self.textAlpha)
        elseif text == "You are now the CEO!" then
            love.graphics.setFont(self.titleFont)
            love.graphics.setColor(0.2, 1, 0.2, self.textAlpha) -- Green color for promotion
            love.graphics.printf(text, 0, y, w * 0.6, "center")
            love.graphics.setFont(self.textFont)
            love.graphics.setColor(1, 1, 1, self.textAlpha)
        elseif text == "Your dream job has been secured!" then
            love.graphics.setColor(0.2, 0.8, 1, self.textAlpha) -- Blue color for dream job
            love.graphics.printf(text, 0, y, w * 0.6, "center")
            love.graphics.setColor(1, 1, 1, self.textAlpha)
        else
            love.graphics.printf(text, 0, y, w * 0.6, "center")
        end
    end
    
    -- Draw corporate achievement box
    if self.fadeInComplete then
        local boxY = h - 150
        love.graphics.setColor(0, 0, 0, 0.8)
        love.graphics.rectangle("fill", 50, boxY, w * 0.6 - 100, 80, 10, 10)
        love.graphics.setColor(1, 1, 1, self.textAlpha)
        love.graphics.rectangle("line", 50, boxY, w * 0.6 - 100, 80, 10, 10)
        
        love.graphics.setFont(self.textFont)
        love.graphics.printf("🏆 ACHIEVEMENT UNLOCKED 🏆", 60, boxY + 10, w * 0.6 - 120, "center")
        love.graphics.printf("\"From Resume to C-Suite\"", 60, boxY + 35, w * 0.6 - 120, "center")
        love.graphics.printf("You've conquered the corporate world!", 60, boxY + 55, w * 0.6 - 120, "center")
    end
    
    -- Draw continue instruction
    if self.showContinueText then
        love.graphics.setFont(self.buttonFont)
        love.graphics.setColor(1, 1, 1, 0.8 + 0.2 * math.sin(self.animationTimer * 3)) -- Blinking effect
        love.graphics.printf("Press [Enter] to return to menu", 0, h - 50, w, "center")
    end
    
    -- Draw decorative elements
    if self.fadeInComplete then
        -- Draw some corporate symbols
        love.graphics.setColor(1, 1, 0.2, 0.3)
        for i = 1, 5 do
            local x = (w * 0.7) + math.sin(self.animationTimer + i) * 50
            local y = 100 + i * 80 + math.cos(self.animationTimer + i) * 20
            love.graphics.printf("💼", x, y, 50, "center")
        end
        
        love.graphics.setColor(0.2, 1, 0.2, 0.3)
        for i = 1, 3 do
            local x = (w * 0.8) + math.cos(self.animationTimer * 0.5 + i) * 30
            local y = 200 + i * 100 + math.sin(self.animationTimer * 0.5 + i) * 15
            love.graphics.printf("💰", x, y, 50, "center")
        end
    end
end

function victory:keypressed(key)
    if key == "return" or key == "space" or key == "escape" then
        print("🎉 Victory acknowledged, returning to menu")
        -- Use love.event to quit or handle the transition differently
        -- We'll let the battle scene handle the transition
        if self.onComplete then
            self.onComplete()
        else
            -- Fallback: try to get gameState without circular dependency
            local success, gameState = pcall(require, "gameState")
            if success then
                gameState:switch("menu")
            else
                print("Unable to access gameState, using love.event.quit")
                love.event.quit()
            end
        end
    end
end

return victory
