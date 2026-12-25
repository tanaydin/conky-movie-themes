-- Before Sunrise (1995): tren penceresi, Viyana'da dönme dolap, şafak, plak dinleme kabini, iki siluet
local _ENV = F.env()
local dawn, blue, wine, blk = 'F8A878', '4A6AA0', 'A84A5E', '1E1E30'
theme {
    font = 'P052', data = 'Lato', radius = 9,
    text = 'FBF0E8', dim = 'ABA4BE', label = 'FFCAA0', accent = 'FFE0A8', warn = 'FFB05A', crit = 'FF8070',
    bars = { dawn, '8EB0E8', 'E88AA0', 'A09ABA', 'F2C46A' }, net = { '8EB0E8', dawn },
    names = { system = 'Westbahnhof, Track 9', net = 'Pretend Phone Call', io = 'The Listening Booth', proc = 'Wandering Vienna', weather = 'Until Morning' }, title_h = 28,
    title = function(y, name, note) text(name, PAD, y + 17, 18, 'FFCAA0', 'l', false, nil, true) if note then text(note, W - PAD, y + 16, 10.5, 'ABA4BE', 'r', false, 'Lato') end F.flow({ PAD, y + 23, PAD + 120, y + 21, PAD + 250, y + 25, W - PAD, y + 22 }, dawn, 1.1) F.flow({ PAD, y + 23, PAD + 120, y + 25, PAD + 250, y + 21, W - PAD, y + 22 }, '8EB0E8', 1.1) end,
    -- ufukta yükselen güneş
    bar = function(x, y, w, h, pct, c, ghost) rrect(x, y + 4, w, 3.6, 1.8, '3E3E5A') if ghost > pct then rrect(x, y + 4, w * ghost / 100, 3.6, 1.8, c, 0.35) end local l = math.max(5, w * pct / 100) grad(x, y + 4, l, 3.6, { { 0, '5A6AA8' }, { 1, c } }, true) glow(x + l, y + 5.8, 11, c, 0.9) dot(x + l, y + 5.8, 3.8, 'FFF2D0') end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '2E3E72' }, { 0.5, 'B86A86' }, { 1, 'FFC488' } }) F.stars(921, 26, 0, 0, W, 60, 'FFFFFF') dot(232, 150, 20, 'FFF0C8') glow(232, 150, 100, 'FFE0A0', 0.8) F.city(922, 172, 18, 42, '5A3E62', 'FFD89A', 16, 30) poly({ 208, 172, 214, 104, 218, 78, 222, 104, 228, 172 }, '5A3E62')
        local cx, cy, a = 344, 92, second() * 0.05 for s = -1, 1, 2 do line({ cx, cy, cx + s * 28, 180 }, blk, 4) end ring(cx, cy, 66, blk, 3) ring(cx, cy, 57, blk, 1.4) for i = 0, 11 do local q = a + i * math.pi / 6 line({ cx, cy, cx + math.cos(q) * 66, cy + math.sin(q) * 66 }, blk, 0.9) if i % 1 == 0 then at(cx + math.cos(q) * 66, cy + math.sin(q) * 66, 0, 1, 1, function() rrect(-6, -1, 12, 10, 2, i % 2 == 0 and 'C8424A' or 'E8B05A') rect(-4, 1, 8, 3.4, 'FFF2D0') end) end end dot(cx, cy, 6, blk)
        rect(0, 172, W, 32, blk) for i = 0, 30 do rect(170 + i * 9, 158, 1.8, 15, blk) end rect(168, 157, 260, 2.6, blk) at(272, 174, 0, 1.55, 1.55, function() F.man(-7, 0, 1.05, blk, { coat = true }) F.blob({ -13, -36, -13, -44, -7, -46, -1, -43, -2, -36, -7, -41 }, '4A2E24') F.man(9, 0, 0.98, '5A2E44', { dress = true }) F.blob({ 2, -25, 2, -39, 9, -43, 16, -38, 15, -25, 9, -34 }, 'E3B45A') line({ -2, -22, 4, -19 }, blk, 3) end)
        F.stamp(PAD - 2, 72, { size = 60, c = 'FFF8EE', c2 = 'FFD8A0', c3 = 'FBEFEA' }) at(56, 176, 0, 1, 1, function() dot(0, 0, 21, '0E0E18') for i = 0, 2 do ring(0, 0, 18 - i * 3.4, '3E3E54', 0.8) end dot(0, 0, 8, wine) dot(0, 0, 1.6, 'FFF2D0') line({ 28, -18, 25, 2, 14, 10 }, 'D5D5E0', 2) dot(28, -18, 3.4, 'D5D5E0') end)
    end, paper = F.fade('2E2E48', '141422'),
}
