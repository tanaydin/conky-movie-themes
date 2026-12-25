-- The Dark Knight (2008): mavi gece, gökdelenler, bulutlara vuran projektör
local _ENV = F.env()
local ice, blue, fire = hex('DCEBFA'), hex('3F8FD8'), hex('F08A3C')
local tall = {}
do local r, x = random(11), -4 while x < W do local w = r(16, 38) tall[#tall + 1] = { x, w, r(22, 78), r(1, 999) } x = x + w end end
local function bat(x, y, s, flap)
    at(x, y, 0, s, s, function() poly({ 0, 0, -3, -4, -4, -1, -14, -6 - flap, -20, 2 + flap, -13, 1, -9, 5, -5, 3, 0, 9, 5, 3, 9, 5, 13, 1, 20, 2 + flap, 14, -6 - flap, 4, -1, 3, -4 }, hex('05080D')) end)
end
theme {
    font = 'Lato Black', data = 'Lato', upper = false,
    text = ice, dim = hex('8FA9C2'), label = hex('8CC0F0'), accent = hex('9FD2FF'), warn = fire, crit = hex('FF6A55'),
    bars = { blue, hex('6FB3EA'), hex('4F7FB0'), hex('7C8FB8'), fire }, net = { hex('5BA8EC'), fire },
    names = { system = 'GOTHAM CITY', net = 'SONAR', io = 'EVIDENCE LOCKER', proc = 'WANTED', weather = 'SKY OVER GOTHAM' },
    title_h = 24,
    title = function(y, name, note)
        poly({ 0, y + 1, 214, y + 1, 200, y + 20, 0, y + 20 }, hex('17324E'))
        poly({ 0, y + 1, 8, y + 1, 4, y + 20, 0, y + 20 }, blue)
        text(name, PAD, y + 15.5, 13, ice)
        if note then text(note, W - PAD, y + 15.5, 10.5, hex('8FA9C2'), 'r', false, 'Lato') end
    end,
    bar = function(x, y, w, h, pct, c, ghost)      -- eğik keskin plakalar
        local n = w // 9
        for i = 0, n - 1 do
            local bx, on = x + i * 9, (i + 0.5) / n * 100
            poly({ bx + 4, y, bx + 10.5, y, bx + 6.5, y + h, bx, y + h }, on <= pct and c or on <= ghost and c or hex('1E3348'), on <= pct and 1 or on <= ghost and 0.4 or 1)
        end
    end,
    clip = true, header_h = 176,
    header = function()
        grad(0, 0, W, 176, { { 0, hex('0A1420') }, { 0.7, hex('24507A') }, { 1, hex('3E759F') } })
        for i = 1, 9 do oval(i * 53 - 40, 34 + i % 3 * 13, 60, 12, hex('5C88AE'), 0.13) end
        poly({ 64, 150, 120, 26, 236, 94 }, hex('E6F3FF'), 0.13)
        poly({ 64, 150, 134, 40, 220, 84 }, hex('E6F3FF'), 0.10)
        oval(178, 60, 70, 42, hex('F2F8FF'), 0.88, 0.25)
        text(clock(), 178, 77, 47, hex('0B1724'), 'c')
        for i, b in ipairs(tall) do
            rect(b[1], 176 - b[3], b[2], b[3], i % 2 == 0 and hex('0A111A') or hex('0E1824'))
            if b[3] > 60 then rect(b[1] + b[2] / 2 - 1, 176 - b[3] - 14, 2, 14, hex('0A111A')) end
            local r = random(math.floor(b[4]))
            for wy = 176 - b[3] + 5, 168, 7 do for wx = b[1] + 4, b[1] + b[2] - 6, 6 do if r() > 0.72 then rect(wx, wy, 2.5, 3, hex('F5C87A'), 0.85) end end end
        end
        local t = second()
        for i = 0, 3 do bat(270 + i * 34 + math.sin(t / 5 + i) * 8, 88 - i * 5 + i % 2 * 12, 0.55 - i * 0.06, (t + i) % 2 * 3) end
        text(date('%A'):upper(), 400, 32, 18, ice, 'r')
        text(date('%d %B %Y'), 400, 50, 13, hex('BFD9F0'), 'r', false, 'Lato')
        text(up(), 400, 66, 11.5, hex('A9C4DD'), 'r', false, 'Lato')
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('0B1520') }, { 0.5, hex('0D1A28') }, { 1, hex('070C13') } }) end,
}
