-- Menu Script with Features
-- Black and Blue Theme with Logo

local screenW, screenH = love.graphics.getWidth(), love.graphics.getHeight()
local menuOpen = true
local features = {
    { name = "Auto Bat", key = "k", enabled = false },
    { name = "Infinite Jump", key = "l", enabled = false },
    { name = "Spin Bit", key = "semicolon", enabled = false },
    { name = "Speed 31", key = "p", enabled = false },
    { name = "Auto Grab", key = "o", enabled = false },
    { name = "Auto Left", key = "u", enabled = false },
    { name = "Auto Right", key = "i", enabled = false },
    { name = "TP Bat", key = "y", enabled = false },
    { name = "Carry Speed", key = "t", enabled = false },
    { name = "Player ESP", key = "r", enabled = false },
}

local selectedIndex = 1
local logoText = "MA LOGO"

function love.load()
    love.window.setTitle("Feature Menu")
end

function love.update(dt)
    -- Toggle menu with Tab key
    if love.keyboard.wasPressed("tab") then
        menuOpen = not menuOpen
    end
    
    if menuOpen then
        -- Navigate menu with arrow keys
        if love.keyboard.wasPressed("up") then
            selectedIndex = selectedIndex - 1
            if selectedIndex < 1 then
                selectedIndex = #features
            end
        elseif love.keyboard.wasPressed("down") then
            selectedIndex = selectedIndex + 1
            if selectedIndex > #features then
                selectedIndex = 1
            end
        end
        
        -- Toggle feature with Enter
        if love.keyboard.wasPressed("return") then
            features[selectedIndex].enabled = not features[selectedIndex].enabled
        end
    end
    
    -- Toggle individual features with their assigned keys
    for i, feature in ipairs(features) do
        if love.keyboard.wasPressed(feature.key) then
            feature.enabled = not feature.enabled
        end
    end
end

function love.draw()
    if menuOpen then
        drawMenu()
    end
end

function drawMenu()
    local menuX = 50
    local menuY = 50
    local menuWidth = 400
    local itemHeight = 35
    local padding = 15
    
    -- Background
    love.graphics.setColor(0.1, 0.1, 0.15, 0.95) -- Dark blue-black
    love.graphics.rectangle("fill", menuX - padding, menuY - padding - 40, menuWidth + padding * 2, (#features * itemHeight) + padding * 3 + 40)
    
    -- Border
    love.graphics.setColor(0, 0.3, 0.8, 1) -- Blue border
    love.graphics.setLineWidth(3)
    love.graphics.rectangle("line", menuX - padding, menuY - padding - 40, menuWidth + padding * 2, (#features * itemHeight) + padding * 3 + 40)
    
    -- Logo
    love.graphics.setColor(0, 0.5, 1, 1) -- Bright blue
    love.graphics.setFont(love.graphics.newFont(24))
    love.graphics.printf(logoText, menuX, menuY - 35, menuWidth, "center")
    
    -- Title
    love.graphics.setColor(0.8, 0.8, 0.8, 1) -- Light gray
    love.graphics.setFont(love.graphics.newFont(14))
    love.graphics.print("Features Menu (TAB to toggle)", menuX, menuY + 10)
    
    -- Features list
    local startY = menuY + 40
    for i, feature in ipairs(features) do
        local y = startY + (i - 1) * itemHeight
        
        -- Highlight selected item
        if i == selectedIndex then
            love.graphics.setColor(0, 0.4, 0.9, 0.3) -- Highlight blue
            love.graphics.rectangle("fill", menuX - padding, y - 5, menuWidth + padding * 2, itemHeight - 5)
        end
        
        -- Feature name
        love.graphics.setColor(0.9, 0.9, 0.9, 1)
        love.graphics.print(feature.name, menuX + 10, y)
        
        -- Status indicator
        if feature.enabled then
            love.graphics.setColor(0, 1, 0, 1) -- Green for enabled
            love.graphics.print("✓ ON", menuX + menuWidth - 80, y)
        else
            love.graphics.setColor(1, 0, 0, 0.7) -- Red for disabled
            love.graphics.print("✗ OFF", menuX + menuWidth - 80, y)
        end
        
        -- Key binding
        love.graphics.setColor(0.5, 0.7, 1, 0.8) -- Light blue
        love.graphics.setFont(love.graphics.newFont(10))
        love.graphics.print("[" .. feature.key:upper() .. "]", menuX + 10, y + 18)
        love.graphics.setFont(love.graphics.newFont(14))
    end
    
    -- Instructions
    love.graphics.setColor(0.6, 0.6, 0.6, 0.8)
    love.graphics.setFont(love.graphics.newFont(10))
    love.graphics.print("↑/↓ Navigate | ENTER Toggle | Key for direct toggle", menuX, startY + (#features * itemHeight) + 10)
end

function love.keypressed(key)
    -- Handle key presses here if needed
end
