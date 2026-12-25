-- 12 Years a Slave (2013): yosunlu meşeler, pamuk tarlası, keman, batan güneş, zincir yerine kopan halka
local _ENV = F.env()
local gold, moss, blk, cotton = 'F0BC62', '7E9A6A', '1C140E', 'F6F2E6'
theme {
    font = 'P052', data = 'Lato', radius = 3,
    text = 'F6EBD6', dim = 'B3A084', label = 'E8C27E', accent = 'FFDFA0', warn = 'EDA348', crit = 'EE6E54',
    bars = { gold, 'A3B88A', cotton, '968A76', 'D8743E' }, net = { 'A3B88A', gold },
    names = { system = 'Solomon Northup', net = 'A Letter North', io = 'The Violin', proc = 'Roll, Jordan, Roll', weather = 'Louisiana, 1841' }, title_h = 28,
    title = function(y, name, note) text(name, PAD, y + 17, 18, 'E8C27E', 'l', false, nil, true) if note then text(note, W - PAD, y + 16.5, 10.5, 'B3A084', 'r', false, 'Lato') end for k = 0, 3 do rect(PAD, y + 20 + k * 1.9, F.INNER, 0.5, 'B3A084', 0.9) end end, note_y = 16,
    -- pamuk kozaları
    bar = F.cells(10, function(x, y, h, c, a, i) if a == 1 then for _, p in ipairs({ { 2.6, 4 }, { 6, 3.6 }, { 4.4, 6.4 } }) do dot(x + p[1], y + p[2], 2.9, c) end line({ x + 4.4, y + 8, x + 4.4, y + h }, '7E6A44', 1.3) else dot(x + 4.4, y + 5, 2.2, c, a) line({ x + 4.4, y + 7, x + 4.4, y + h }, c, 1, a) end end, '54452F', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, 'B8542E' }, { 0.6, 'F2A85A' }, { 1, 'FFE0A0' } }) dot(282, 116, 32, 'FFF2C8') glow(282, 116, 120, 'FFE6A8', 0.75) F.hills(891, 138, 4, 204, '7A5A34', 1, 50, true) rect(0, 144, W, 60, '4A3A22')
        F.blob({ 372, 160, 380, 108, 364, 62, 380, 56, 394, 100, 410, 160 }, blk) for i, q in ipairs({ { 376, 60, 296, 40 }, { 384, 70, 440, 40 }, { 380, 58, 350, 14 }, { 382, 82, 316, 76 } }) do F.flow({ q[1], q[2], (q[1] + q[3]) / 2, (q[2] + q[4]) / 2 - 8, q[3], q[4] }, blk, 7) end for i, q in ipairs({ { 300, 34, 26 }, { 340, 18, 32 }, { 392, 24, 36 }, { 424, 44, 24 }, { 318, 66, 17 } }) do oval(q[1], q[2], q[3], q[3] * 0.55, '2E3A22') end local s = math.sin(second() / 3) * 2 for i = 0, 10 do local x = 284 + i * 14 F.flow({ x, 40 + i % 3 * 6, x + s * 0.5, 58 + i % 3 * 8, x + s, 74 + i % 4 * 9 }, moss, 2.4, 0.85) end
        F.man(258, 162, 1.05, blk, { hat = true }) local r = random(892) for j = 0, 2 do for i = 0, 26 do local x, y = i * 17 + j * 8 + r(-3, 3) - 8, 166 + j * 15 line({ x, y + 12, x, y }, '6A5A34', 1.3) for _, p in ipairs({ { -2.4, 0 }, { 2.4, -1 }, { 0, -3.4 } }) do dot(x + p[1], y + p[2], 2.6 + j * 0.4, cotton, 0.95) end end end
        F.veil('C66A3A', 186, 146, 0.45) F.stamp(PAD - 2, 72, { size = 60, c = 'FFF6E0', c2 = 'FFE6A8', c3 = 'FFF0D6' }) at(134, 128, 0.95, 0.72, 0.72, function() local v = '8E3E1A' F.blob({ -15, 26, -19, 12, -10, 2, -13, -10, 0, -18, 13, -10, 10, 2, 19, 12, 15, 26, 0, 31 }, v) rect(-2.4, -52, 4.8, 40, blk) rect(-5, 20, 10, 2.4, blk) F.flow({ -8, 0, -6, 6, -9, 12 }, blk, 1.3) F.flow({ 8, 0, 6, 6, 9, 12 }, blk, 1.3) for i = -1, 1 do line({ i * 1.4, -48, i * 1.8, 22 }, 'FFF0D6', 0.5) end dot(0, -54, 3.4, blk) end)
    end, paper = F.fade('3B2B1D', '19120B'),
}
