-- The Treasure of the Sierra Madre (1948): dağlar, altın tozu savuran rüzgâr, eşekler, eleme tavası
local _ENV = F.env()
local gold, rock = 'F2C04A', '6A5442'
theme {
    font = 'URW Bookman', data = 'Lato', radius = 3,
    text = 'F4E8CE', dim = 'B09C7E', label = gold, accent = 'FFDC86', warn = 'F0A244', crit = 'EA6A4C',
    bars = { gold, 'B8A68A', '9CB0A4', '8C7C68', 'DC7440' }, net = { '9CB0A4', gold },
    names = { system = 'Tampico', net = 'Stinking Badges', io = 'The Mine', proc = 'Prospectors', weather = 'Norther in the Hills' }, title_h = 27,
    title = function(y, name, note, i) text(name, PAD, y + 16, 16, gold, 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, 'B09C7E', 'r', false, 'Lato') end local r = random(i * 11) for k = 0, 90 do local x = r() ^ 0.7 dot(PAD + x * F.INNER, y + 22.5 + r(-1.6, 1.6), r(0.5, 1.3), gold, 1 - x * 0.6) end end,
    -- altın külçeleri
    bar = F.cells(11, function(x, y, h, c, a) poly({ x + 1.8, y + 2.4, x + 8, y + 2.4, x + 9.8, y + h - 1, x, y + h - 1 }, c, a) if a == 1 then poly({ x + 2.6, y + 3.4, x + 7.2, y + 3.4, x + 7.6, y + 5, x + 2.2, y + 5 }, 'FFF6CC', 0.8) end end, '4C3F30', 0.99),
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '9A8E7A' }, { 1, 'F2DDAC' } }) dot(376, 40, 20, 'FFF6D8') F.hills(611, 92, 38, 202, 'B8A284', 1, 44) F.hills(612, 122, 26, 202, '8E7658', 1, 38) F.hills(613, 160, 8, 202, rock, 1, 50) for i, q in ipairs({ { 194, 168, 0.9 }, { 404, 164, 1.1 } }) do at(q[1], q[2], 0, q[3], q[3], function() rrect(-3, -34, 7, 36, 3, '4E5A3A') F.flow({ -3, -14, -11, -16, -11, -26 }, '4E5A3A', 4.4) F.flow({ 4, -18, 12, -20, 12, -30 }, '4E5A3A', 4.4) end) end
        for i, x in ipairs({ 232, 290, 348 }) do at(x, 184 + i % 2 * 3, 0, 0.92, 0.92, function() local c = '33261C' F.blob({ -16, -12, -17, -22, 0, -25, 14, -22, 14, -11, 0, -9 }, c) F.blob({ 12, -20, 20, -33, 31, -28, 29, -24, 22, -24, 17, -12 }, c) line({ 20, -31, 18, -42 }, c, 2.4) line({ 23, -31, 24, -42 }, c, 2.4) for _, q in ipairs({ -13, -8, 8, 12 }) do line({ q, -13, q, 0 }, c, 2.6) end rrect(-11, -33, 17, 15, 4, 'C8A06A') rect(-11, -27, 17, 1.6, '8E6A3E') end) F.man(x - 28, 188, 0.92, '33261C', { hat = true }) end
        local t, r = second(), random(614) for i = 1, 90 do local x = (r(0, 440) + t * r(6, 16)) % 440 local y = 60 + r(0, 120) + math.sin(x / 40 + i) * 9 if x > 170 or y > 140 then line({ x, y, x + 5, y - 1 }, gold, 1.4, r(0.35, 0.95)) end end
        F.stamp(PAD - 2, 72, { size = 56, c = '2A1E15', c2 = '9A4A14', c3 = '2A1E15' }) oval(60, 178, 36, 11, '4A4640') oval(60, 176, 31, 8, '6E6A62') for i = 1, 14 do dot(60 + r(-22, 22), 177 + r(-4, 4), r(1.2, 2.6), gold) end glow(60, 176, 26, gold, 0.5)
    end, paper = F.fade('3A2E22', '19130D'),
}
