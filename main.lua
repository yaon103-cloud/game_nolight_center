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

    local rg = require("room_graphics")

    -- draw order per spec
    rg.drawRoomShell()
    rg.drawAmbientDetails()
    rg.drawTelescope()
    rg.drawDoor()
    rg.drawBreakerPanel()
    rg.drawSocket()
    rg.drawMonitorConsole()
    rg.drawGenerator()
    rg.drawLooseCable()

    -- lamp glow (before lamp)
    rg.drawLamp(640, 90, lightVisible)

    -- button on top
    rg.drawPowerButton(button, powerOn, button.hover)

    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.print("Observatory room", 20, 20)
end
