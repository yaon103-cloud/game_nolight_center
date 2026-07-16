function love.load()
    love.window.setTitle("Blackout Observatory")
    love.window.setMode(1280, 720)
    button = { x = 1120, y = 260, w = 52, h = 34, inner = { x = 1132, y = 272, w = 28, h = 10 }, hover = false }
    powerOn = false
    lightVisible = false
    lightTimer = 0
end

function love.update(dt)
    local mx, my = love.mouse.getPosition()
    if mx >= button.x and mx <= button.x + button.w and my >= button.y and my <= button.y + button.h then
        button.hover = true
    else
        button.hover = false
    end

    if powerOn then
        lightTimer = lightTimer + dt
        if lightTimer < 0.08 then
            lightVisible = true
        elseif lightTimer < 0.15 then
            lightVisible = false
        elseif lightTimer < 0.25 then
            lightVisible = true
        elseif lightTimer < 0.34 then
            lightVisible = false
        else
            lightVisible = true
        end
    else
        -- when power is off, ensure timer and visibility reset
        lightTimer = 0
        lightVisible = false
    end
end

function love.mousepressed(x, y, mouseButton)
    if mouseButton ~= 1 then return end
    if x < button.x or x > button.x + button.w or y < button.y or y > button.y + button.h then return end

    if not powerOn then
        -- turn on: start blink sequence
        powerOn = true
        lightTimer = 0
        lightVisible = true
    else
        -- turn off immediately, cancel any blinking
        powerOn = false
        lightTimer = 0
        lightVisible = false
    end
end

function love.draw()
    love.graphics.clear(0.04, 0.06, 0.12, 1)

    love.graphics.setLineWidth(4)

    love.graphics.setColor(0.18, 0.20, 0.28, 1)
    love.graphics.rectangle("fill", 0, 0, 1280, 320)

    love.graphics.setColor(0.12, 0.10, 0.15, 1)
    love.graphics.rectangle("fill", 0, 320, 1280, 400)

    if lightVisible then
        love.graphics.setColor(0.95, 0.85, 0.20, 0.04)
        love.graphics.circle("fill", 640, 90, 130)
        love.graphics.setColor(0.95, 0.85, 0.20, 0.07)
        love.graphics.circle("fill", 640, 90, 90)
        love.graphics.setColor(0.95, 0.85, 0.20, 0.10)
        love.graphics.circle("fill", 640, 90, 55)
    end

    love.graphics.setColor(0.90, 0.92, 0.70, 1)
    love.graphics.circle("fill", 640, 90, 34)
    if lightVisible then
        love.graphics.setColor(0.95, 0.85, 0.20, 1)
    else
        love.graphics.setColor(0.12, 0.14, 0.18, 1)
    end
    love.graphics.circle("fill", 640, 90, 24)
    love.graphics.setColor(0.60, 0.60, 0.60, 1)
    love.graphics.rectangle("fill", 600, 110, 80, 16)

    love.graphics.setColor(0.40, 0.42, 0.45, 1)
    love.graphics.rectangle("fill", button.x, button.y, button.w, button.h)
    love.graphics.setColor(0.20, 0.20, 0.20, 1)
    local innerY = button.inner.y
    if powerOn then
        innerY = innerY + 3
    end
    love.graphics.rectangle("fill", button.inner.x, innerY, button.inner.w, button.inner.h)

    love.graphics.setColor(0.28, 0.28, 0.30, 1)
    love.graphics.line(640, 90, 640, 140)
    love.graphics.line(640, 140, 1120, 140)
    love.graphics.line(1120, 140, 1120, 260)

    if button.hover then
        love.graphics.setColor(0.95, 0.72, 0.18, 1)
        love.graphics.setLineWidth(3)
        love.graphics.rectangle("line", button.x, button.y, button.w, button.h)
    end

    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.print("Observatory room", 20, 20)
end
