-- Jaws (1975): yüzeyde yüzücü, derinden yükselen gölge, sarı varil, sallanan tekne, plaj şemsiyeleri
local _ENV = F.env()
local sea, deep, yel, red, wht = '2E9AC0', '0A3A5E', 'F8CC3A', 'E0402E', 'F2F8FA'
theme {
    font = 'League Spartan', data = 'Lato', radius = 8,
    text = 'EFF8FC', dim = '8EB8CC', label = 'A8E0F4', accent = 'FFD85A', warn = 'FFAE48', crit = 'FF7462',
    bars = { '5AC0E4', yel, red, '86A6BA', 'F2904A' }, net = { '5AC0E4', yel },
    names = { system = 'Amity Island', net = 'Two Notes, Repeating', io = 'The Orca’s Hold', proc = 'Bigger Boat', weather = 'Fourth of July' }, title_h = 27,
    title = function(y, name, note) text(name, PAD, y + 15.5, 16, 'EFF8FC', 'l', true) if note then text(note, W - PAD, y + 15, 10.5, '8EB8CC', 'r', false, 'Lato') end local p = {} for i = 0, 38 do p[#p + 1] = PAD + i * 10 p[#p + 1] = y + 22.6 + math.sin(i * 0.9 + second() * 0.5) * 1.3 end F.flow(p, '5AC0E4', 1.4) local x = PAD + 250 + math.sin(second() / 6) * 40 F.blob({ x, y + 23, x + 4, y + 16, x + 10, y + 13.6, x + 10, y + 19, x + 14, y + 23 }, '86A6BA') end,
    -- köpekbalığı dişleri
    bar = F.cells(8, function(x, y, h, c, a) poly({ x, y + 0.6, x + 7.4, y + 0.6, x + 4.4, y + h }, c, a) if a == 1 then poly({ x + 1.6, y + 1.8, x + 4, y + 1.8, x + 3.9, y + 6.6 }, 'FFFFFF', 0.55) end end, '1E5678', 0.99),
    clip = true, header_h = 206,
    header = function()
        grad(0, 0, W, 70, { { 0, '7ED0EC' }, { 1, 'F2F2D8' } }) F.hills(961, 58, 4, 70, 'E3CE9A', 1, 50, true) for i = 0, 5 do local x = 184 + i * 21 line({ x, 64, x, 50 }, '8E6A4A', 1.2) F.wedge(x, 53, 9, math.pi, 2 * math.pi, i % 2 == 0 and red or yel) end grad(0, 62, W, 144, { { 0, '3EB0D4' }, { 1, deep } }) local t = second() local p = { 0, 74 } for i = 0, 21 do p[#p + 1] = i * 20 p[#p + 1] = 66 + math.sin(i * 1.1 + t * 0.5) * 2 end p[#p + 1] = 420 p[#p + 1] = 74 poly(p, 'BFEAF4') for i = 0, 5 do poly({ 200 + i * 34, 70, 214 + i * 34, 70, 190 + i * 46, 206, 160 + i * 46, 206 }, 'FFFFFF', 0.07) end
        at(380, 66 + math.sin(t / 2) * 1.4, math.sin(t / 2) * 0.05, 1, 1, function() poly({ -30, -10, 30, -14, 24, 5, -24, 5 }, wht) rect(-30, -4, 58, 3, deep) rect(-12, -25, 18, 14, wht) rect(-9, -22, 12, 6, deep) line({ 10, -12, 10, -40 }, '6E5A46', 1.8) line({ 10, -38, -10, -24 }, '6E5A46', 0.9) end) at(236, 72 + math.sin(t) * 1.6, 0.2, 1, 1, function() rrect(-13, -9, 26, 17, 5, yel) rect(-8, -9, 2, 17, 'C89A1E') rect(5, -9, 2, 17, 'C89A1E') end)
        at(306, 68, 0, 1, 1, function() line({ -14, 0, -2, 2, 12, 1 }, 'F0C09A', 5) line({ -2, 2, -9, 11 }, 'F0C09A', 3) line({ 12, 1, 25, 7 }, 'F0C09A', 3) line({ 12, 1, 24, -1 }, 'F0C09A', 3) dot(-17, -1, 4.6, 'F0C09A') F.blob({ -22, -1, -20, -7, -12, -6, -14, -2 }, '6E3E22') rect(0, -1, 9, 5, red) end)
        at(306, 212 - (math.sin(t / 6) + 1) * 4, 0, 1.12, 1.12, function() local g = '6E8EA2' F.blob({ -52, 12, -46, -34, -28, -70, -8, -98, 0, -104, 8, -98, 28, -70, 46, -34, 52, 12 }, g) F.blob({ -36, 12, -34, -24, -22, -50, 0, -60, 22, -50, 34, -24, 36, 12 }, 'DCE8EE') F.blob({ -26, 0, -25, -26, -12, -46, 0, -49, 12, -46, 25, -26, 26, 0, 0, 8 }, '3A0E16') for i = 0, 6 do local a = math.pi + 0.35 + i * 0.41 local cx, cy = math.cos(a) * 23, -20 + math.sin(a) * 27 poly({ cx - 4.4, cy - 1, cx + 4.4, cy - 1, cx * 0.86, cy + 11 }, 'FFFFFF') end for i = 0, 4 do poly({ -19 + i * 8, 7, -11 + i * 8, 7, -15 + i * 8, -5 }, 'FFFFFF') end dot(-30, -56, 3, '0A1620') dot(30, -56, 3, '0A1620') end) for i = 1, 12 do ring(256 + i * 23 % 110, 196 - (i * 17 + t * 4) % 120, 1.4 + i % 3, 'FFFFFF', 0.9, 0.55) end
        F.stamp(PAD - 2, 58, { size = 58, c = red, c2 = '0A3A5E', c3 = 'E3F6FC' }) at(56, 172, 0, 1, 1, function() rrect(-32, -20, 64, 40, 4, wht) rrect(-30, -18, 60, 36, 3, red) text('BEACH', 0, -3, 12, wht, 'c', true) text('CLOSED', 0, 11, 12, wht, 'c', true) end)
    end, paper = F.fade('0E4468', '06213A'),
}
