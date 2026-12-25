-- Dead Poets Society (1989): masanın üstünde duran öğrenciler, sonbahar, mağaradaki mum, kitap, yaka arması
local _ENV = F.env()
local wine, gold, wood, green = '7A2430', 'E3B35A', '6A4228', '3E5A46'
theme {
    font = 'C059', data = 'Lato', radius = 4,
    text = 'F6ECD8', dim = 'B9A288', label = gold, accent = 'FFDC92', warn = 'EFA446', crit = 'F0705A',
    bars = { gold, 'C8505A', '8EB08E', '9C8A78', 'E8864A' }, net = { '8EB08E', 'C8505A' },
    names = { system = 'Welton Academy', net = 'Whispers in the Cave', io = 'Five Centuries of Verse', proc = 'O Captain! My Captain!', weather = 'Vermont in Autumn' }, title_h = 28,
    title = function(y, name, note) text(name, PAD, y + 16.5, 17, gold, 'l', false, nil, true) if note then text(note, W - PAD, y + 16, 10.5, 'B9A288', 'r', false, 'Lato') end F.flow({ PAD, y + 22, PAD + 60, y + 23.4, PAD + 130, y + 21.6, PAD + 200, y + 23 }, 'C8505A', 1.5) F.flow({ PAD + 200, y + 23, PAD + 206, y + 19, PAD + 212, y + 22, PAD + 208, y + 25, PAD + 218, y + 23, W - PAD, y + 22 }, 'C8505A', 1.1) end,
    -- mum: yüzde ile uzayan fitilli ışık
    bar = function(x, y, w, h, pct, c, ghost) rrect(x, y + 4, w, 5, 1.4, '4A382C') if ghost > pct then rrect(x, y + 4, w * ghost / 100, 5, 1.4, c, 0.35) end local l = math.max(6, w * pct / 100) rrect(x, y + 3.4, l - 5, 6.2, 1.4, c) F.blob({ x + l * 0.4, y + 9, x + l * 0.4 + 2, y + 11.6, x + l * 0.4 + 5, y + 9 }, c) line({ x + l - 5, y + 6.4, x + l - 2, y + 6.4 }, 'F6ECD8', 1) glow(x + l + 1, y + 6, 9, 'FFC86A', 0.9) F.blob({ x + l - 2, y + 6.4, x + l + 0.4, y + 3.6, x + l + 6, y + 5.4, x + l + 0.4, y + 9 }, 'FFD88A') end,
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, 'D9C49C') rect(178, 0, 242, 120, wood) for i = 0, 2 do local x = 188 + i * 78 rect(x, 0, 66, 104, 'F2B45A') grad(x, 0, 66, 104, { { 0, 'CFE4E8' }, { 1, 'F8D08A' } }) clip(x, 0, 66, 104, function() F.tree(x + 20, 112, 1.25, '5A3A24', 'D8622E') F.tree(x + 56, 110, 1, '5A3A24', 'E89A2E') end) rect(x + 31, 0, 3.4, 104, wood) for k = 0, 2 do rect(x, 26 + k * 28, 66, 2.6, wood) end end rect(0, 120, W, 84, 'B08A5E') rect(0, 118, W, 4, '7A5638')
        for i, q in ipairs({ { 214, 186, 1.05 }, { 268, 196, 1.2 }, { 330, 190, 1.12 }, { 388, 196, 1.2 } }) do at(q[1], q[2], 0, q[3], q[3], function() rect(-22, -26, 44, 5, '5A3A24') rect(-19, -22, 3.4, 26, '4A2E1C') rect(16, -22, 3.4, 26, '4A2E1C') rect(-17, -21, 34, 7, wood) F.man(0, -26, 0.98, '22304A', { coat = true }) poly({ -2.4, -58, 2.6, -58, 0, -50 }, 'FFFFFF') rect(-0.6, -57, 1.6, 7, wine) dot(4, -53, 1.6, gold) end) end
        F.veil('E3CFA6', 196, 204, 0.98) F.stamp(PAD - 2, 72, { size = 58, c = '2E1E16', c2 = wine, c3 = '3A281C' }) at(66, 178, 0, 1, 1, function() F.blob({ 0, 8, -20, 2, -40, 6, -40, -16, -20, -20, 0, -13 }, 'FBF3E0') F.blob({ 0, 8, 20, 2, 40, 6, 40, -16, 20, -20, 0, -13 }, 'F2E6CA') for i = 0, 3 do line({ -34, -11 + i * 4.4, -7, -9 + i * 4.4 }, 'B09A7E', 1) line({ 7, -9 + i * 4.4, 34, -11 + i * 4.4 }, 'B09A7E', 1) end line({ 0, -13, 0, 9 }, wine, 1.6) end) at(136, 192, 0, 1, 1, function() rect(-4.4, -24, 9, 24, 'FFFBEA') F.flame(0, -25, 0.55) oval(0, 0, 11, 3, gold) end)
    end, paper = F.fade('3E2A20', '1B120E'),
}
