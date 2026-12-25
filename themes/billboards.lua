-- Three Billboards Outside Ebbing, Missouri (2017): sisli yolda üç kızıl ilan panosu, tulum, geyik
local _ENV = F.env()
local red, mist, olive, blk = 'C8261E', 'C9D2CC', '6A7A56', '1E1A16'
theme {
    font = 'Liberation Sans', data = 'Lato', upper = true, radius = 2,
    text = 'F2EDE2', dim = 'A8A394', label = 'F08070', accent = 'FFFFFF', warn = 'E8A448', crit = 'FF6656',
    bars = { 'E0483C', 'A9BCA8', 'E3CE9A', '8C8A7E', 'E08A4A' }, net = { 'A9BCA8', 'E0483C' },
    names = { system = 'Still No Arrests?', net = 'Ebbing Advertising', io = 'The Case File', proc = 'How Come, Chief?', weather = 'Drinkwater Road' }, title_h = 28,
    title = function(y, name, note) rect(PAD, y + 1, 228, 20, red) for i = 0, 3 do rect(PAD + 24 + i * 58, y + 21, 3, 5, '8C8A7E') end text(name, PAD + 8, y + 16, 13, blk, 'l', true) if note then text(note, W - PAD, y + 15, 10, 'A8A394', 'r', false, 'Lato') end end, note_y = 15,
    -- yan yana panolar
    bar = F.cells(16, function(x, y, h, c, a) rect(x, y, 14, 7.6, c, a) rect(x + 2.4, y + 7.6, 1.2, h - 7.6, c, a) rect(x + 10.4, y + 7.6, 1.2, h - 7.6, c, a) if a == 1 then rect(x + 2.4, y + 2.4, 9, 1, blk, 0.8) rect(x + 3.6, y + 4.6, 6.6, 1, blk, 0.8) end end, '4E483E', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, 'AEBCB8' }, { 1, 'E6E3CE' } }) F.hills(761, 96, 14, 204, '9AAA9A', 1, 50, true) F.hills(762, 122, 8, 204, '7E8E6E', 1, 60, true) rect(0, 144, W, 60, olive) poly({ 306, 126, 312, 126, 250, 204, 80, 204 }, '7A7870') for i = 0, 3 do local k = (i / 3) ^ 1.6 line({ 308 - k * 104, 132 + k * 54, 308 - k * 104 - 6 - k * 12, 136 + k * 60 }, 'F2E08A', 1 + k * 3) end
        for i, q in ipairs({ { 334, 118, 0.42, 'HOW COME?' }, { 350, 128, 0.68, 'NO ARRESTS' }, { 352, 156, 1.12, 'STILL WAITING' } }) do at(({ 212, 270, 354 })[i], ({ 134, 146, 184 })[i], 0, ({ 0.4, 0.62, 1.04 })[i], ({ 0.4, 0.62, 1.04 })[i], function() for _, x in ipairs({ -44, 0, 44 }) do rect(x - 2, -44, 4, 46, blk) end rect(-60, -90, 120, 50, blk) rect(-57, -87, 114, 44, red) text(q[4], 0, -59, 13.4, blk, 'c', true) rect(-60, -39, 120, 2.4, '4E483E') end) end
        at(256, 200, 0, 1.15, 1.15, function() line({ -3, -20, -4, 0 }, '3E5A7A', 5) line({ 4, -20, 5, 0 }, '3E5A7A', 5) F.blob({ -8, -16, -8, -37, 0, -40, 8, -37, 8, -16 }, '3E5A7A') line({ -7, -35, -13, -25, -6, -19 }, '3E5A7A', 4) line({ 7, -35, 13, -25, 6, -19 }, '3E5A7A', 4) dot(0, -45, 4.8, 'E3B894') F.wedge(0, -46.6, 6, math.pi - 0.1, 2 * math.pi + 0.1, 'E8E2D0') rect(-6.6, -48.6, 13, 2.4, red) end) at(206, 178, 0, 0.7, 0.7, function() F.blob({ -18, -18, -14, -26, 8, -27, 16, -38, 24, -39, 22, -32, 14, -18 }, '8E5E3A') for _, x in ipairs({ -14, -9, 8, 12 }) do line({ x, -18, x, 0 }, '8E5E3A', 2.4) end end)
        F.veil('C3CCC4', 176, 144, 0.85) F.stamp(PAD - 2, 72, { size = 54, c = blk, c2 = red, c3 = '2E2A24', upper = true, sub = 'Lato' })
    end, paper = F.fade('342E28', '161310'),
}
