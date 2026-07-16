local room = {}

local palette = {
    background = {0.04, 0.06, 0.12},
    wall = {0.18, 0.20, 0.28},
    floor = {0.12, 0.10, 0.15},
    metalDark = {0.20, 0.22, 0.26},
    metalMid = {0.40, 0.42, 0.45},
    metalLight = {0.60, 0.62, 0.65},
    outline = {0.06, 0.06, 0.08},
    screenOff = {0.06, 0.14, 0.16},
    cable = {0.28, 0.28, 0.30},
    amber = {0.95, 0.85, 0.20},
    amberBright = {0.98, 0.90, 0.30},
    cyanDark = {0.10, 0.18, 0.22}
}

local function setc(c, a)
    if a then
        love.graphics.setColor(c[1], c[2], c[3], a)
    else
        love.graphics.setColor(c[1], c[2], c[3], 1)
    end
end

function room.drawRoomShell()
    -- wall
    setc(palette.wall)
    love.graphics.rectangle("fill", 0, 0, 1280, 320)
    -- floor
    setc(palette.floor)
    love.graphics.rectangle("fill", 0, 320, 1280, 400)

    -- wall seams
    love.graphics.setLineWidth(3)
    setc(palette.outline)
    love.graphics.line(0, 160, 1280, 160)

    -- vertical supports
    setc(palette.metalDark)
    for i=1,4 do
        local x = 200 * i
        love.graphics.rectangle("fill", x-6, 20, 12, 280)
    end

    -- floor panels
    setc(palette.outline, 0.12)
    for i=0,15 do
        love.graphics.line(i*80, 320, i*80, 720)
    end

    -- bolts on wall
    setc(palette.metalLight)
    for i=1,10 do
        love.graphics.circle("fill", 60*i, 40, 3)
    end

    -- top right pipe
    setc(palette.metalMid)
    love.graphics.setLineWidth(6)
    love.graphics.line(980, 20, 1180, 20)
    love.graphics.line(1180, 20, 1180, 80)
end

function room.drawTelescope()
    -- base platform
    setc(palette.metalDark)
    love.graphics.polygon("fill", 70, 360, 260, 340, 300, 360, 120, 380)
    -- tube
    setc(palette.metalMid)
    love.graphics.polygon("fill", 80, 150, 340, 120, 360, 140, 120, 180)
    -- lens rim
    setc(palette.outline)
    love.graphics.circle("line", 340, 120, 26)
    setc(palette.cyanDark)
    love.graphics.circle("fill", 340, 120, 20)
    -- joint
    setc(palette.metalLight)
    love.graphics.circle("fill", 120, 180, 18)
    setc(palette.outline)
    love.graphics.circle("line", 120, 180, 18)
    -- support
    setc(palette.metalDark)
    love.graphics.rectangle("fill", 180, 360, 20, 80)
end

function room.drawMonitorConsole()
    -- desk
    setc(palette.metalDark)
    love.graphics.rectangle("fill", 30, 420, 320, 160)
    -- monitors
    setc(palette.metalMid)
    love.graphics.rectangle("fill", 50, 360, 120, 80)
    love.graphics.rectangle("fill", 200, 360, 120, 80)
    setc(palette.screenOff)
    love.graphics.rectangle("fill", 60, 370, 100, 60)
    love.graphics.rectangle("fill", 210, 370, 100, 60)
    -- keyboard
    setc(palette.metalLight)
    love.graphics.rectangle("fill", 90, 480, 220, 18)
    -- small buttons
    setc(palette.metalMid)
    for i=1,5 do
        love.graphics.rectangle("fill", 60 + (i-1)*28, 506, 20, 10)
    end
end

function room.drawGenerator()
    setc(palette.metalDark)
    love.graphics.rectangle("fill", 480, 480, 240, 160)
    -- frame
    setc(palette.metalMid)
    love.graphics.setLineWidth(6)
    love.graphics.rectangle("line", 470, 470, 260, 180)
    -- vents
    setc(palette.outline)
    for i=0,6 do
        love.graphics.line(500+i*24, 520, 500+i*24, 560)
    end
    -- fuel cap
    setc(palette.metalLight)
    love.graphics.circle("fill", 700, 500, 10)
    -- gauge
    setc(palette.screenOff)
    love.graphics.circle("fill", 540, 520, 16)
    love.graphics.circle("fill", 580, 520, 12)
end

function room.drawBreakerPanel()
    setc(palette.metalDark)
    love.graphics.rectangle("fill", 960, 280, 160, 220)
    setc(palette.outline)
    love.graphics.setLineWidth(4)
    love.graphics.rectangle("line", 960, 280, 160, 220)
    -- switches
    setc(palette.metalMid)
    for i=0,2 do
        for j=0,2 do
            love.graphics.rectangle("fill", 980 + j*44, 300 + i*44, 36, 28)
        end
    end
    -- gauges
    setc(palette.screenOff)
    love.graphics.circle("fill", 1030, 420, 12)
    love.graphics.circle("fill", 1070, 420, 8)
end

function room.drawSocket()
    setc(palette.metalMid)
    love.graphics.rectangle("fill", 1060, 540, 48, 36)
    setc(palette.outline)
    love.graphics.rectangle("line", 1060, 540, 48, 36)
    setc(palette.metalLight)
    love.graphics.circle("fill", 1084, 558, 4)
    love.graphics.circle("fill", 1100, 558, 4)
end

function room.drawLooseCable()
    setc(palette.cable)
    love.graphics.setLineWidth(6)
    love.graphics.line(600, 560, 680, 560, 760, 560, 980, 560)
    -- plug
    setc(palette.metalLight)
    love.graphics.rectangle("fill", 980, 548, 18, 12)
    setc(palette.outline)
    love.graphics.rectangle("line", 980, 548, 18, 12)
end

function room.drawLamp(cx, cy, lightVisible)
    -- mount
    setc(palette.metalDark)
    love.graphics.rectangle("fill", cx-40, cy-20, 80, 12)
    -- outer rim
    setc(palette.outline)
    love.graphics.circle("line", cx, cy, 34)
    -- glass body
    if lightVisible then
        setc(palette.amber, 0.9)
        love.graphics.circle("fill", cx, cy, 24)
        setc(palette.amberBright)
        love.graphics.circle("line", cx, cy, 24)
    else
        setc(palette.cyanDark)
        love.graphics.circle("fill", cx, cy, 24)
    end
    -- support bar
    setc(palette.metalLight)
    love.graphics.rectangle("fill", cx-40, cy+10, 80, 8)
    -- protection bars
    setc(palette.outline)
    love.graphics.setLineWidth(3)
    love.graphics.line(cx-10, cy-18, cx-10, cy+18)
    love.graphics.line(cx, cy-20, cx, cy+20)
    love.graphics.line(cx+10, cy-18, cx+10, cy+18)
end

function room.drawPowerButton(b, powerOn, hover)
    -- plate
    setc(palette.metalMid)
    love.graphics.rectangle("fill", b.x, b.y, b.w, b.h)
    setc(palette.outline)
    love.graphics.setLineWidth(3)
    love.graphics.rectangle("line", b.x, b.y, b.w, b.h)
    -- screws
    setc(palette.metalLight)
    love.graphics.circle("fill", b.x+6, b.y+6, 3)
    love.graphics.circle("fill", b.x+b.w-6, b.y+6, 3)
    love.graphics.circle("fill", b.x+6, b.y+b.h-6, 3)
    love.graphics.circle("fill", b.x+b.w-6, b.y+b.h-6, 3)
    -- switch inside
    local innerY = b.inner.y
    if powerOn then innerY = innerY + 3 end
    setc(palette.metalDark)
    love.graphics.rectangle("fill", b.inner.x, innerY, b.inner.w, b.inner.h)
    -- inner hole
    setc(palette.outline)
    love.graphics.rectangle("line", b.inner.x, innerY, b.inner.w, b.inner.h)
    -- hover outline
    if hover then
        setc(palette.amber, 1)
        love.graphics.setLineWidth(3)
        love.graphics.rectangle("line", b.x-2, b.y-2, b.w+4, b.h+4)
    end
end

function room.drawDoor()
    setc(palette.metalDark)
    love.graphics.rectangle("fill", 1200, 160, 64, 360)
    setc(palette.outline)
    love.graphics.rectangle("line", 1200, 160, 64, 360)
    setc(palette.metalLight)
    love.graphics.circle("fill", 1224, 340, 6)
end

function room.drawAmbientDetails()
    -- small junction box
    setc(palette.metalMid)
    love.graphics.rectangle("fill", 720, 260, 44, 36)
    setc(palette.outline)
    love.graphics.rectangle("line", 720, 260, 44, 36)
    -- short cable
    setc(palette.cable)
    love.graphics.setLineWidth(4)
    love.graphics.line(764, 280, 820, 320)
end

return room
