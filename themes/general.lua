-- The General (1926): buharlı lokomotif, mahmuzda oturan makinist, yanan köprü, iki bayrak, duman
local _ENV = F.env()
local ink, sep, cream, red = '1E1812', 'C8A468', 'F4E8CC', 'B8442E'
theme {
    font = 'URW Bookman', data = 'Lato', radius = 3,
    text = '3A2A1C', dim = '8E785A', label = '7A4218', accent = 'A83A1E', warn = '9A5800', crit = 'B4281A',
    bars = { '9A6230', '5E7A7E', red, '9A8A70', 'D08A3E' }, net = { '5E7A7E', '9A6230' },
    names = { system = 'Engine No. 3', net = 'Telegraph Office', io = 'Coal & Timber', proc = 'The Great Chase', weather = 'Marietta, Georgia, 1862' },
    core = function(i) return 'Wheel ' .. i end, title_h = 28,
    title = function(y, name, note) text(name, PAD, y + 16, 15.5, '7A4218', 'l', true) if note then text(note, W - PAD, y + 15.6, 10.5, '8E785A', 'r', false, 'Lato') end for i = 0, 47 do rect(PAD + i * 8, y + 20.4, 4, 5, 'C9B38A') end rect(PAD, y + 21, F.INNER, 1.1, '5E4630') rect(PAD, y + 24, F.INNER, 1.1, '5E4630') end, note_y = 15,
    -- raylarda ilerleyen lokomotif
    bar = function(x, y, w, h, pct, c, ghost) for i = 0, w // 6 do rect(x + i * 6, y + h - 2, 3, 2.4, 'D5BF96') end rect(x, y + h - 2.4, w, 1.1, '8E785A') if ghost > pct then rect(x, y + h - 3.4, w * ghost / 100, 2, c, 0.4) end local l = math.max(18, w * pct / 100) for i = 0, (l - 30) // 13 do rrect(x + l - 30 - i * 13, y + 3, 11, 5, 1, c, 0.85) end at(x + l - 9, y + h - 2.4, 0, 1, 1, function() rect(-8, -5, 15, 4, c) rect(-8, -9.4, 5, 6, c) rect(3, -9, 2.6, 5, c) poly({ 7, -3, 10, 0, 7, 0 }, c) for k = 0, 2 do dot(-6 + k * 5, -0.8, 1.7, ink) end end) for i = 0, 2 do dot(x + l - 7 - i * 5, y - 0.4 - i * 0.5, 1.5 + i * 0.4, 'B9A888', 0.8 - i * 0.2) end end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, 'D9BE8C' }, { 1, 'F6EACC' } }) F.hills(1091, 88, 22, 204, 'C4AA7A', 1, 44, true) for i = 0, 11 do F.pine(174 + i * 24, 142 - i % 3 * 7, 1, i % 2 == 0 and 'A08A60' or '8E7A54') end rect(0, 142, W, 62, 'B0986A') local t = second() rect(150, 176, 280, 5, ink) for i = 0, 11 do line({ 160 + i * 24, 180, 160 + i * 24, 206 }, '5E4630', 4) line({ 160 + i * 24, 180, 184 + i * 24, 206 }, '5E4630', 2) end F.flame(400, 180, 1.1) F.flame(414, 178, 0.8)
        for i = 0, 8 do dot(328 - i * 19 + math.sin(t / 3 + i) * 4, 66 - i * 5.4, 9 + i * 3.4, 'FBF4E2', 0.75 - i * 0.05) end
        at(290, 176, 0, 1.12, 1.12, function() rect(-62, -14, 124, 5, ink) rect(-60, -52, 36, 39, '6E4A2E') rect(-64, -56, 44, 5, ink) rect(-53, -46, 21, 15, cream) rrect(-26, -40, 78, 26, 7, '3E342A') for _, x in ipairs({ -12, 10, 32 }) do rect(x, -40, 2.6, 26, sep) end F.blob({ -12, -40, -12, -50, -5, -54, 2, -50, 2, -40 }, sep) F.blob({ 14, -40, 15, -47, 20, -50, 25, -47, 26, -40 }, sep) rect(36, -60, 7, 21, ink) poly({ 28, -76, 51, -76, 44, -58, 35, -58 }, ink) rect(27, -79, 25, 4, sep) rect(52, -46, 10, 12, sep) dot(63, -40, 4, 'FFF6D0') poly({ 58, -14, 84, 0, 58, 0 }, red) for i = 0, 3 do line({ 59 + i * 5, -12 + i * 2.6, 60 + i * 7, 0 }, ink, 1) end for _, x in ipairs({ -42, -12 }) do ring(x, -13, 13, red, 3) for k = 0, 3 do local a = k * 0.785 + t * 0.7 line({ x - math.cos(a) * 12, -13 - math.sin(a) * 12, x + math.cos(a) * 12, -13 + math.sin(a) * 12 }, red, 1.4) end dot(x, -13, 3, ink) end dot(22, -7, 7, ink) dot(42, -7, 7, ink) dot(22, -7, 3, red) dot(42, -7, 3, red) local k = math.sin(t * 0.7) * 4 rect(-46, -14 + k, 40, 3, sep) at(-44, -13 + k, 0, 1, 1, function() end) F.man(-41, -14 - 8, 0.62, ink) dot(-41, -45, 3.4, 'F0DCC0') rect(-46, -49, 10, 2.4, ink) end)
        F.veil('E3CC9C', 184, 142, 0.7) F.stamp(PAD - 2, 72, { size = 54, c = ink, c2 = 'A83A1E', c3 = '3A2A1C' }) for i = 0, 1 do at(38 + i * 48, 198, 0, 1, 1, function() rect(-1, -46, 2, 48, ink) local w_ = math.sin(t + i) * 2 for k = 0, 2 do F.flow({ 1, -42 + k * 7, 15, -41 + w_ + k * 7, 31, -43 + k * 7 }, k == 1 and cream or i == 0 and red or '4E6A7E', 7) end end) end
    end, paper = F.fade('FAF1DC', 'EBDBB8'),
}
