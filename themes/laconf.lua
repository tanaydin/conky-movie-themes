-- L.A. Confidential (1997): klasik otomobil, palmiyeler, projektörler, manşet, rozet
local _ENV = F.env()
local gold, red, night = 'EBC26A', 'C83A34', '1A1C30'
local function palm(x, y, s, c) at(x, y, 0, s, s, function() F.flow({ 0, 0, 2, -40, 0, -78 }, c, 3) for i = 0, 8 do local a = math.pi * 0.95 + i * math.pi * 1.1 / 8 F.flow({ 0, -78, math.cos(a) * 12, -80 + math.sin(a) * 10, math.cos(a) * 24, -74 + math.sin(a) * 6 }, c, 2.6) end end) end
theme {
    font = 'League Spartan', data = 'Lato', radius = 4,
    text = 'F6EEDC', dim = 'A8A0AE', label = gold, accent = 'FFE09A', warn = 'F2A646', crit = 'FF6C5C',
    bars = { gold, red, '8EB8D0', '94909E', 'E8844A' }, net = { '8EB8D0', gold },
    names = { system = 'City of Angels', net = 'Hush-Hush Tips', io = 'Evidence Room', proc = 'The Nite Owl', weather = 'Off the Record' }, title_h = 27,
    title = F.icon_title(function(x, y) F.blob({ x - 7, y - 6, x, y - 8.6, x + 7, y - 6, x + 6, y + 3, x, y + 8, x - 6, y + 3 }, gold) F.star(x, y - 0.6, 4.4, night, 1, 6, 0.5) end, 'F6EEDC', { size = 15.5, rule = '6E5E48' }),
    -- krom çizgili gövde
    bar = F.tube({ h = 8, r = 4, track = '34364E', over = function(x, y, w, h, c) rect(x + 2, y + 1.2, math.max(0, w - 4), 1.4, 'FFFFFF', 0.6) for i = 0, 2 do if w > 24 then rect(x + w - 16 + i * 4, y + 3.4, 2.2, 3.4, night, 0.5) end end end, tip = function(x, y) dot(x - 1, y, 3.2, 'FFF6D0') glow(x, y, 10, 'FFF0B8', 0.8) end }),
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '16172C' }, { 0.6, '6A3A5E' }, { 1, 'F09A5E' } }) local t = second() / 6 for i, q in ipairs({ { 230, 0.3 }, { 310, -0.2 }, { 390, 0.25 } }) do at(q[1], 168, q[2] + math.sin(t + i) * 0.18, 1, 1, function() poly({ -2, 0, 2, 0, 22, -240, -22, -240 }, 'FFF2C8', 0.24) end) end F.hills(441, 142, 10, 202, '2E2240', 1, 50, true) F.city(442, 166, 14, 46, '1A1C30', 'FFD98A', 14, 26)
        palm(206, 172, 1.1, '0E0F1C') palm(396, 174, 1.35, '0E0F1C') palm(372, 172, 0.9, '0E0F1C') rect(0, 168, W, 34, '141526') for i = 0, 8 do rect((i * 54 + second() * -4) % 480 - 40, 190, 26, 2.4, gold, 0.8) end F.car(294, 188, 1.45, 'B83A44', 'classic', { dark = '0E0F1C' }) glow(364, 170, 40, 'FFF2C0', 0.8)
        F.stamp(PAD - 2, 72, { size = 58, c = 'F8F0DC', c2 = gold, c3 = 'E8DCCC' }) at(74, 160, -0.05, 1, 1, function() rect(-52, -20, 104, 42, 'EFE6CE') text('HUSH-HUSH', 0, -5, 15.5, 'A82A24', 'c', true) rect(-46, -1, 92, 1.4, '2A2420') for i = 0, 3 do rect(-46, 4 + i * 4, 40, 1.6, '8A7E6C') rect(4, 4 + i * 4, i == 3 and 24 or 42, 1.6, '8A7E6C') end end)
    end, paper = F.fade('262840', '10111E'),
}
