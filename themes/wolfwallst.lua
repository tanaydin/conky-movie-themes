-- The Wolf of Wall Street (2013): uçuşan dolarlar, borsa şeridi, yat, tırmanan grafik
local _ENV = F.env()
local green, gold, navy = '2FA866', 'F2C44A', '10233E'
theme {
    font = 'League Spartan', data = 'Lato', radius = 4,
    text = 'F4F2E8', dim = '93A8B4', label = gold, accent = '7CF0A8', warn = 'F6AE42', crit = 'FF6A58',
    bars = { green, gold, '6EB4DC', '8E9CA6', 'F07A4A' }, net = { green, gold },
    names = { system = 'Stratton Oakmont', net = 'Cold Calls', io = 'Penny Stocks', proc = 'The Sales Floor', weather = 'Long Island Sound' }, title_h = 27,
    title = function(y, name, note, i) text(name, PAD, y + 15, 15.5, 'F4F2E8', 'l', true) if note then text(note, W - PAD, y + 14.5, 10.5, '93A8B4', 'r', false, 'Lato') end local r, x, Y = random(i * 13), PAD, y + 22 while x < W - PAD - 8 do local n = Y + r(-2.6, 2.6) if x + 12 > W - PAD - 12 then n = y + 18 end n = math.max(y + 18, math.min(y + 25, n)) line({ x, Y, x + 12, n }, n < Y and green or 'E8553F', 1.5) x, Y = x + 12, n end end,
    -- banknot destesi
    bar = F.cells(13, function(x, y, h, c, a) rrect(x, y + 1, 11.4, h - 2, 1, c, a) if a == 1 then F.frame(x + 1.2, y + 2.2, 9, h - 4.4, 0.5, navy, 0.6) dot(x + 5.7, y + h / 2, 2, navy, 0.6) end end, '2A4258', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '1E5E9A' }, { 1, 'A9DCEC' } }) F.city(401, 158, 40, 110, '16436E', 'BFE4F4', 16, 34) rect(0, 156, W, 48, '1E6E96') for i = 0, 12 do rect((i * 41 + second()) % 440 - 20, 164 + i * 7 % 34, 22, 1.4, 'CFEFF6', 0.6) end
        at(292, 180, math.sin(second()) * 0.012, 1, 1, function() poly({ -104, -6, 98, -6, 122, -20, 96, 12, -92, 12 }, 'FFFFFF') rect(-104, -2, 212, 2.6, navy) poly({ -80, -6, -70, -24, 62, -24, 82, -6 }, 'EEF3F6') rect(-64, -20, 112, 7, navy) poly({ -52, -24, -44, -40, 26, -40, 42, -24 }, 'FFFFFF') rect(-38, -36, 60, 6, navy) line({ -10, -40, -4, -62 }, 'FFFFFF', 2.4) oval(-20, -44, 12, 3, 'FFFFFF') at(84, -26, 0, 0.7, 0.7, function() oval(0, -8, 15, 6, gold) rect(-30, -14, 60, 1.8, gold) rect(12, -10, 22, 2.4, gold) end) end)
        local t, r = second(), random(402) for i = 1, 22 do local x, y = r(180, 420), (r(0, 170) + t * r(1, 5)) % 170 - 10 at(x, y, r(-0.8, 0.8) + math.sin(t / 4 + i) * 0.3, 1, 0.8 + math.sin(t / 3 + i) * 0.2, function() rect(-13, -7, 26, 14, '7CC08A') F.frame(-11, -5, 22, 10, 0, '2E7A4A', 0.8) dot(0, 0, 3.4, '2E7A4A') end) end
        F.stamp(PAD - 2, 72, { size = 58, c = 'FFFFFF', c2 = 'FFDC6A', c3 = 'F2F8FC' }) line({ 24, 188, 44, 176, 56, 182, 78, 160, 92, 168, 120, 142, 152, 150 }, 'FFFFFF', 3) poly({ 148, 142, 162, 146, 151, 156 }, 'FFFFFF')
    end, paper = F.fade('1A3350', '0C1626'),
}
