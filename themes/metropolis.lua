-- Metropolis (1927): art deco kule şehri, ışın halkaları içindeki robot, on saatlik kadran
local _ENV = F.env()
local gold, steel = 'E3C27A', '8E9CA8'
theme {
    font = 'League Spartan', data = 'URW Gothic', upper = true, radius = 0,
    text = 'F1ECDC', dim = 'A19A88', label = gold, accent = 'FFE3A0', warn = 'E8AA4E', crit = 'EE6E54',
    bars = { gold, 'A9B8C4', 'D88A4A', '8A857A', 'E05E40' }, net = { 'A9B8C4', gold },
    names = { system = 'The Heart Machine', net = 'New Tower of Babel', io = 'The Depths', proc = 'Ten-Hour Shift', weather = 'Above the Skyways' }, title_h = 27,
    title = function(y, name, note) poly({ PAD, y + 18, PAD, y + 11, PAD + 3, y + 11, PAD + 3, y + 6, PAD + 6, y + 6, PAD + 6, y, PAD + 8, y, PAD + 8, y + 6, PAD + 11, y + 6, PAD + 11, y + 11, PAD + 14, y + 11, PAD + 14, y + 18 }, gold) text(name, PAD + 22, y + 15.5, 14, gold, 'l', true) if note then text(note, W - PAD, y + 15, 9.5, 'A19A88', 'r', false, 'URW Gothic') end for i = 0, 2 do rect(PAD + i * 7, y + 20 + i * 2, F.INNER - i * 14, 0.9, gold, 1 - i * 0.28) end end,
    -- basamaklı deco sütunlar
    bar = F.cells(8, function(x, y, h, c, a) rect(x, y + 4, 6.6, h - 4, c, a) rect(x + 1.2, y + 2, 4.2, 2, c, a) rect(x + 2.4, y - 0.4, 1.8, 2.4, c, a) end, '3E3C38'),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '14161C' }, { 1, '5A5446' } }) for i = 0, 6 do local a = -2.7 + i * 0.36 poly({ 304, 210, 304 + math.cos(a) * 330, 210 + math.sin(a) * 330, 304 + math.cos(a + 0.12) * 330, 210 + math.sin(a + 0.12) * 330 }, gold, 0.13) end
        for i, q in ipairs({ { 186, 40, 96 }, { 226, 34, 134 }, { 346, 34, 146 }, { 384, 44, 104 } }) do local x, w_, h_ = q[1], q[2], q[3] rect(x, 204 - h_, w_, h_, '2A2C30') rect(x + 6, 192 - h_, w_ - 12, 12, '2A2C30') rect(x + 13, 176 - h_, w_ - 26, 16, '2A2C30') for k = 0, w_ // 8 - 1 do rect(x + 3 + k * 8, 210 - h_, 2.6, h_, k % 2 == 0 and gold or steel, 0.45) end end line({ 220, 124, 350, 96 }, steel, 4) line({ 224, 146, 400, 140 }, steel, 4) for i = 0, 5 do dot((236 + i * 28 + second() * 2) % 170 + 226, 142, 1.8, 'FFE3A0') end
        at(304, 200, 0, 1, 1, function() local m, d = 'D9B96A', '8E6E34' F.blob({ -30, 6, -28, -46, -20, -66, 20, -66, 28, -46, 30, 6 }, m) F.blob({ -13, -66, -16, -88, -10, -106, 0, -111, 10, -106, 16, -88, 13, -66 }, m) for _, s in ipairs({ -1, 1 }) do dot(s * 6, -89, 2, '2A2018') oval(s * 11, -40, 8, 8, 'F2DDA0') line({ s * 4, -99, s * 9, -97 }, d, 1.4) end line({ 0, -90, 0, -80 }, d, 1.6) line({ -4, -74, 4, -74 }, d, 1.8) for i = 0, 3 do line({ -22, -24 + i * 7, 22, -24 + i * 7 }, d, 1.2) end poly({ -5, -111, 5, -111, 0, -120 }, m) end)
        for i = 0, 2 do local y = 204 - ((second() * 3 + i * 46) % 138) oval(304, y, 52, 9, 'FFF1C6', 0.10) at(304, y, 0, 1, 0.18, function() ring(0, 0, 52, 'FFF1C6', 3) end) end
        F.stamp(PAD - 2, 72, { size = 58, c = 'F6F0DC', c2 = gold, c3 = 'D9D2BE', upper = true, sub = 'URW Gothic' }) local cx, cy = 46, 170 ring(cx, cy, 24, gold, 2.4) for i = 1, 10 do local a = i * math.pi / 5 - math.pi / 2 text(tostring(i), cx + math.cos(a) * 17, cy + math.sin(a) * 17 + 3, 8, 'F1ECDC', 'c', true) end local a = second() / 60 * 2 * math.pi - math.pi / 2 line({ cx, cy, cx + math.cos(a) * 11, cy + math.sin(a) * 11 }, 'FFE3A0', 2)
    end, paper = F.fade('2A2A2B', '121214'),
}
