-- The Deer Hunter (1978): sisli dağda geyik, çelik fabrikası bacaları, kırmızı kafa bandı, tek kurşun
local _ENV = F.env()
local org, mist, pine, blk, red = 'E8803A', 'C5D0D2', '2E4240', '121A1C', 'CC3428'
theme {
    font = 'C059', data = 'Lato', radius = 4,
    text = 'EEF1EC', dim = '93A3A4', label = 'EDB383', accent = 'FFD2A0', warn = 'EBA048', crit = 'F0604A',
    bars = { org, '94B4B8', 'D5C9A6', '7E8E90', red }, net = { '94B4B8', org },
    names = { system = 'Clairton Works', net = 'Welsh’s Jukebox', io = 'The Cadillac Trunk', proc = 'One Shot', weather = 'Mountain Air' }, title_h = 28,
    title = F.icon_title(function(x, y) line({ x, y + 8, x, y + 1 }, 'EDB383', 2) for s = -1, 1, 2 do F.flow({ x, y + 2, x + s * 6, y - 1, x + s * 8, y - 8 }, 'EDB383', 1.6) line({ x + s * 5, y, x + s * 3, y - 6 }, 'EDB383', 1.4) line({ x + s * 7, y - 3, x + s * 10, y - 5 }, 'EDB383', 1.2) end end, 'EEF1EC', { size = 16.5, dx = 26, italic = true, bold = false, rule = '4E6264' }),
    -- tek kurşun: ucu sivri kovanlar
    bar = F.cells(7, function(x, y, h, c, a) rect(x + 0.6, y + 5, 4.4, h - 6.2, c, a) F.blob({ x + 0.6, y + 5, x + 1.2, y + 2, x + 2.8, y - 0.6, x + 4.4, y + 2, x + 5, y + 5 }, a == 1 and 'EFE3C6' or c, a) rect(x, y + h - 1.4, 5.6, 1.4, c, a) end, '34474A', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '5E7E8A' }, { 0.6, 'E3B48E' }, { 1, 'F2D2A8' } }) for i, q in ipairs({ { 76, 40, '9EB0B4' }, { 106, 28, '7E949A' }, { 134, 20, '5A7378' } }) do F.hills(1050 + i, q[1], q[2], 204, q[3], 1, 36 - i * 3) for k = 0, 4 do oval(150 + k * 70 + math.sin(second() / 9 + i + k) * 12, q[1] + 38, 52, 7, 'F0E6DC', 0.32) end end
        rect(0, 178, W, 26, blk) for i, x in ipairs({ 186, 206, 226 }) do rect(x - 4, 118 + i * 7, 8, 62, blk) for k = 0, 3 do dot(x + k * 7 + math.sin(second() / 5 + k) * 3, 112 + i * 7 - k * 9, 5 + k * 2.4, 'F6E3CC', 0.5) end end poly({ 180, 180, 180, 160, 196, 152, 196, 160, 212, 152, 212, 160, 240, 152, 240, 180 }, blk) for i = 0, 4 do rect(186 + i * 11, 166, 6, 5, org) end glow(214, 170, 44, org, 0.6)
        F.blob({ 252, 214, 262, 166, 300, 146, 350, 140, 430, 152, 430, 214 }, pine) F.blob({ 250, 214, 280, 180, 340, 168, 430, 176, 430, 214 }, blk) F.pine(404, 172, 1.5, blk) F.pine(272, 184, 0.8, blk) F.pine(420, 180, 1.1, blk)
        at(340, 142, 0, 1.25, 1.25, function() local c = '1E1812' for _, x in ipairs({ -19, -14, 9, 14 }) do line({ x, -20, x + (x % 2 == 0 and 1 or -1), 1 }, c, 2.8) end F.blob({ -23, -20, -24, -32, -10, -34, 6, -34, 15, -36, 17, -22, 8, -17, -10, -18 }, c) F.blob({ 8, -26, 13, -42, 19, -54, 27, -50, 21, -36, 17, -24 }, c) F.blob({ 18, -51, 23, -58, 38, -51, 36, -47, 25, -48 }, c) F.blob({ 19, -55, 11, -60, 17, -61 }, c) for s = -1, 1, 2 do F.flow({ 22, -57, 22 + s * 10, -66, 22 + s * 14, -82 }, c, 2.2) line({ 22 + s * 8, -64, 22 + s * 5, -77 }, c, 1.8) line({ 22 + s * 12, -72, 22 + s * 21, -80 }, c, 1.8) end line({ -23, -30, -27, -25 }, 'EEF1EC', 2.4) end)
        F.veil('7A8E92', 186, 176, 0.6) F.stamp(PAD - 2, 72, { size = 58, c = 'FFFFFF', c2 = 'FFD8A8', c3 = 'F6F4EC' }) at(56, 176, 0, 1, 1, function() F.flow({ -28, 4, -8, -5, 14, 1, 28, -4 }, red, 8) F.blob({ -28, 0, -42, 8, -38, 14, -26, 7 }, red) F.blob({ -28, 4, -38, 20, -31, 21, -23, 7 }, red) dot(-27, 4, 4.4, '9A2018') end) at(108, 184, 0.6, 1, 1, function() rect(-4, -8, 8, 17, 'D8A85A') F.blob({ -4, -8, -3, -15, 0, -20, 3, -15, 4, -8 }, 'B87A4A') rect(-5, 9, 10, 3, 'D8A85A') end)
    end, paper = F.fade('24312F', '0F1617'),
}
