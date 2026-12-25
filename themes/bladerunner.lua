-- Blade Runner (1982): alevli bacalar, yağmur, uçan araç, dev neon reklam, origami tekboynuz, piramit
local _ENV = F.env()
local org, cyan, mag, blk = 'FF9A4A', '4AE0E8', 'FF4A8A', '080B12'
local function uni(x, y, s, c) at(x, y, 0, s, s, function() poly({ -20, -16, 6, -20, 12, -8, -14, -6 }, c) poly({ 6, -20, 15, -38, 22, -34, 12, -8 }, c, 0.8) poly({ 15, -38, 30, -33, 21, -29 }, c) line({ 18, -38, 24, -54 }, c, 1.6) for _, q in ipairs({ { -17, -8, -22, 6 }, { -10, -7, -10, 6 }, { 6, -9, 4, 6 }, { 11, -9, 20, 2 } }) do poly({ q[1] - 2.4, q[2], q[1] + 2.4, q[2], q[3], q[4] }, c, 0.92) end poly({ -20, -16, -32, -9, -21, -9 }, c, 0.7) end) end
theme {
    font = 'League Spartan', data = 'Liberation Sans Narrow', upper = true, radius = 2,
    text = 'E9EEF0', dim = '8296A2', label = 'FFB87A', accent = '7AF0F4', warn = 'FFAA48', crit = 'FF5A54',
    bars = { org, cyan, mag, '7A8E9A', 'F8DC7A' }, net = { cyan, org },
    names = { system = 'Tyrell Corporation', net = 'Esper Terminal', io = 'Memory Implants', proc = 'Nexus-6', weather = 'Los Angeles, 2019' },
    core = function(i) return ({ 'Roy', 'Pris', 'Leon', 'Zhora' })[i] or 'Unit ' .. i end, title_h = 27,
    title = function(y, name, note, i) uni(PAD + 7, y + 18, 0.34, 'E9EEF0') text(name, PAD + 25, y + 16, 14.5, 'FFB87A', 'l', true) if note then text(note, W - PAD, y + 15, 11, '8296A2', 'r', false, 'Liberation Sans Narrow') end grad(PAD + 25, y + 21, F.INNER - 25, 1.6, { { 0, org }, { 0.5, mag }, { 1, cyan } }, true) end,
    -- ıslak neon tüp
    bar = function(x, y, w, h, pct, c, ghost) rrect(x, y + 2, w, 4.4, 2.2, '1E2A34') if ghost > pct then rrect(x, y + 2, w * ghost / 100, 4.4, 2.2, c, 0.35) end local l = math.max(4, w * pct / 100) rrect(x - 1, y + 0.6, l + 2, 7.2, 3.6, c, 0.3) rrect(x, y + 2, l, 4.4, 2.2, c) rect(x + 2, y + 3.4, math.max(0, l - 4), 1.3, 'FFFFFF', 0.8) for i = 0, l // 12 do rect(x + i * 12, y + 9, 5 + i % 3 * 2, 1, c, 0.4) end end,
    clip = true, header_h = 206,
    header = function()
        local t = second() grad(0, 0, W, 206, { { 0, '0E1420' }, { 0.6, '5E3A3A' }, { 1, 'E88A4A' } }) poly({ 214, 150, 262, 62, 302, 62, 350, 150 }, '2A2028') for j = 0, 7 do for i = 0, 5 + j do if (i * 7 + j * 5) % 3 ~= 0 then rect(265 - j * 5.6 + i * 7, 68 + j * 10, 2.6, 2.6, 'FFD88A', 0.85) end end end for i, x in ipairs({ 206, 364, 396 }) do rect(x - 5, 92 + i * 6, 10, 80, blk) F.flame(x, 92 + i * 6, 1.1 + (t + i) % 3 * 0.35) end
        F.city(931, 206, 30, 70, blk, 'FFC47A', 16, 34) rect(376, 118, 40, 88, blk) rect(380, 122, 32, 52, '14384A') glow(396, 148, 44, mag, 0.55) oval(396, 146, 10, 13, 'F2C8B0') F.blob({ 384, 146, 385, 130, 396, 126, 408, 131, 408, 146, 402, 138, 390, 138 }, '14141E') oval(392, 145, 1.8, 1, blk) oval(401, 145, 1.8, 1, blk) oval(396.4, 152.6, 3, 1.4, 'E0243E') for i = 0, 6 do rect(380, 123 + i * 7.4, 32, 1, '000000', 0.35) end for i, q in ipairs({ { 230, 164, cyan, '龍' }, { 326, 158, mag, '酒' }, { 350, 178, org, '麺' } }) do local on = (t + i) % 8 ~= 0 F.frame(q[1] - 9, q[2] - 13, 18, 20, 2, q[3], 1.2, on and 1 or 0.3) text(q[4], q[1], q[2] + 2.4, 14, q[3], 'c', true, 'Noto Serif CJK JP') glow(q[1], q[2], 24, q[3], on and 0.6 or 0.1) end
        at(240 + t * 1.6, 44 - t * 0.25, -0.08, 1, 1, function() F.blob({ -23, 2, -20, -7, -6, -12, 10, -10, 23, -1, 20, 5, -18, 6 }, '18222E') F.blob({ -4, -8, 8, -8, 17, -2, -2, -1 }, '7AD8E8', 0.8) dot(-22, 1, 2.4, 'FF4A4A') glow(23, 2, 22, 'E9FBFF', 1) rect(-10, -14, 10, 2, t % 2 == 0 and '4A8AFF' or 'FF4A4A') poly({ 23, 0, 74, -3, 74, 17 }, 'E9FBFF', 0.25) end)
        F.rain(80, 'BFE4F0', 0.4, 0, 206, 0.1) F.veil(blk, 190, 206, 0.72) F.stamp(PAD - 2, 72, { size = 60, c = 'F4F6F6', c2 = org, c3 = 'D5E0E4', upper = true, sub = 'Liberation Sans Narrow' }) uni(58, 192, 1, 'E9EEF0')
    end, paper = F.fade('18212B', '080B11'),
}
