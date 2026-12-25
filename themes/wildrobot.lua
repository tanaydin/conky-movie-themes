-- The Wild Robot (2024): yuvarlak robot, kaz yavrusu, tilki, sonbahar ormanı, göç eden kazlar
local _ENV = F.env()
local org, teal, moss, glowc = 'F08A3A', '3EB0A8', '5E8A4A', '8AF0E4'
theme {
    font = 'Quicksand', data = 'Lato', radius = 14,
    text = 'F6F4E4', dim = 'A3BCA6', label = 'A8E8DC', accent = 'FFD27A', warn = 'FFAE48', crit = 'FF8468',
    bars = { org, teal, 'E8D06A', '8EA898', 'F0684A' }, net = { teal, org },
    names = { system = 'ROZZUM Unit 7134', net = 'Learning Mode', io = 'The Nest', proc = 'The Wild Ones', weather = 'Migration Season' }, title_h = 27,
    title = F.icon_title(function(x, y) dot(x, y, 8, 'DDE6E0') rrect(x - 6, y - 3.4, 12, 7, 3.4, '1E2E30') dot(x - 2.6, y, 1.6, glowc) dot(x + 2.6, y, 1.6, glowc) end, 'F6F4E4', { size = 16, dx = 25, rule = '4E7A6A' }),
    -- kaz tüyleri
    bar = F.cells(9, function(x, y, h, c, a) F.blob({ x, y + h, x + 0.6, y + 4, x + 5, y - 0.4, x + 7.4, y + 1, x + 6, y + 6.4 }, c, a) line({ x, y + h, x + 5.4, y + 2 }, a == 1 and 'FFFFFF' or c, 0.7, a * 0.7) end, '35523F', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, 'F2A85A' }, { 0.6, 'FBDC9A' }, { 1, 'A8C88A' } }) dot(238, 66, 25, 'FFF6D8') glow(238, 66, 90, 'FFF0C0', 0.8) F.hills(811, 116, 16, 204, '9AB08A', 1, 50, true) for i, q in ipairs({ { 190, 158, 1.5, 'D8622E' }, { 412, 160, 2, 'C84E28' }, { 220, 148, 1, 'E8A03A' }, { 384, 150, 1.3, 'E8A03A' } }) do F.tree(q[1], q[2], q[3], '5A3A26', q[4]) end F.blob({ -10, 214, -10, 168, 120, 160, 260, 154, 430, 162, 430, 214 }, moss)
        local t = second() for i = -3, 3 do F.bird(288 + i * 14 + t * 0.4, 28 + math.abs(i) * 8, 0.7, '3A3A34') end
        at(304, 184, 0, 1.12, 1.12, function() for _, s in ipairs({ -1, 1 }) do line({ s * 11, -34, s * 13, -14, s * 13, 0 }, 'A9B8B4', 6) oval(s * 14, 2, 9, 4, 'C9D6D0') F.flow({ s * 23, -62, s * 36, -48, s * 32, -30 }, 'A9B8B4', 5) dot(s * 32, -28, 5, 'DDE6E0') end dot(0, -54, 26, 'DDE6E0') F.wedge(0, -54, 26, 0.3, 2.8, 'B9C9C2') dot(0, -54, 6.4, '1E2E30') dot(0, -54, 3.8, glowc) glow(0, -54, 17, glowc, 0.7) F.blob({ -18, -76, -11, -70, -14, -62 }, moss) oval(0, -92, 20, 16, 'DDE6E0') rrect(-15, -98, 30, 13, 6.5, '1E2E30') local b = t % 7 == 0 and 0.6 or 4 for _, x in ipairs({ -7, 7 }) do glow(x, -91.5, 8, glowc, 0.8) oval(x, -91.5, 3.6, b, glowc) end line({ 0, -108, 0, -114 }, 'A9B8B4', 1.8) dot(0, -115, 2.2, glowc) end)
        at(342, 151, 0, 1, 1, function() F.blob({ -9, 0, -8, -8, 3, -10, 10, -4, 6, 3, -4, 4 }, 'F2C84A') dot(7, -12, 5, 'F2C84A') poly({ 11, -13, 17, -11, 11, -9 }, org) dot(8.4, -13, 1, '1E2E30') end) at(236, 190, 0, 1, 1, function() F.blob({ -16, 0, -17, -12, -6, -18, 8, -16, 11, 0 }, 'E0702E') F.blob({ -14, -4, -32, -10, -36, -24, -24, -20, -14, -12 }, 'E0702E') F.blob({ -30, -12, -36, -24, -28, -22 }, 'FFFFFF') F.blob({ 3, -14, 4, -26, 14, -28, 25, -18, 12, -13 }, 'E0702E') poly({ 5, -25, 4, -35, 11, -28 }, '8E3E1A') poly({ 12, -27, 15, -36, 18, -25 }, '8E3E1A') dot(24, -18, 1.6, '1E2E30') dot(14, -21, 1.3, '1E2E30') F.blob({ 10, -15, 24, -18, 14, -12 }, 'FFFFFF') end)
        local r = random(812) for i = 1, 14 do local x, y = (r(0, W) + math.sin(t / 5 + i) * 12), (r(0, 200) + t * r(1, 3)) % 200 F.blob({ x - 4, y, x, y - 2.4, x + 4, y, x, y + 2.4 }, i % 2 == 0 and 'D8622E' or 'E8A03A', 0.9) end F.veil('F6BC74', 180, 160, 0.7)
        F.stamp(PAD - 2, 72, { size = 58, c = '24403A', c2 = 'B8421A', c3 = '24403A' })
    end, paper = F.fade('28463A', '12241E'),
}
