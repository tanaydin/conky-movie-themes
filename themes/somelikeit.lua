-- Some Like It Hot (1959): sahildeki deck, saksofon, inciler, ukulele, gece treni
local _ENV = F.env()
local pink, gold, blk, cream = 'F0708E', 'E8B84A', '1C1A1E', 'FFF3E4'
theme {
    font = 'League Spartan', data = 'Lato', radius = 12,
    text = '2E2228', dim = '937E84', label = 'C23A60', accent = 'C8284E', warn = 'A85E00', crit = 'C41E2E',
    bars = { pink, '3A9AA8', gold, '8A7E90', 'E86A3A' }, net = { '3A9AA8', pink },
    names = { system = 'Society Syncopators', net = 'Upper Berth 7', io = 'The Bass Case', proc = 'Nobody’s Perfect', weather = 'Seminole-Ritz, Florida' }, title_h = 28,
    title = function(y, name, note) text(name, PAD, y + 15.5, 16, 'C23A60', 'l', true) if note then text(note, W - PAD, y + 15, 10.5, '937E84', 'r', false, 'Lato') end for i = 0, 47 do local x = PAD + 3 + i * 8 dot(x, y + 23 + math.sin(i / 47 * math.pi * 4) * 1.6, 2.5, 'FFFFFF') ring(x, y + 23 + math.sin(i / 47 * math.pi * 4) * 1.6, 2.5, 'D9B9BE', 0.7) end end,
    -- piyano/ukulele telleri yerine müzikal notalar
    bar = F.cells(11, function(x, y, h, c, a, i) local o = i % 3 * 1.4 oval(x + 3, y + h - 1.6 - o, 2.9, 2.1, c, a, -0.3) line({ x + 5.6, y + h - 2 - o, x + 5.6, y + 0.4 - o + 1 }, c, 1.3, a) line({ x + 5.6, y + 1.4 - o + 1, x + 8.4, y + 3.8 - o }, c, 1.6, a) end, 'E8CFC8'),
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, 'F8A0AE' }, { 1, 'FFE4C0' } }) dot(376, 50, 24, 'FFF6DC') rect(0, 128, W, 30, '4AB0B8') for i = 0, 9 do rect((i * 53 + second()) % 450 - 20, 134 + i * 5 % 20, 24, 1.4, 'FFFFFF', 0.7) end rect(0, 156, W, 46, 'F6DCA8') rect(190, 78, 64, 80, cream) for j = 0, 3 do for i = 0, 3 do rrect(196 + i * 14, 86 + j * 17, 8, 11, 4, '7EB8C0') end end poly({ 184, 78, 222, 56, 260, 78 }, 'E06A5A') line({ 222, 56, 222, 42 }, blk, 1.4) poly({ 222, 42, 236, 46, 222, 51 }, pink)
        for i, q in ipairs({ { 274, blk, 'sax' }, { 318, pink, 'uke' }, { 362, '3A6A9A', 'bass' } }) do at(q[1], 194, math.sin(second() * 1.5 + i) * 0.03, 1.6, 1.6, function() F.man(0, 0, 1, q[2], { dress = true }) dot(0, -38, 5.2, 'F2C8A4') F.blob({ -6.4, -35, -7, -44, 0, -46, 7, -43, 6.4, -35, 4, -41, -4, -41 }, ({ '4A2E1E', 'F6DC8A', '8E4A2A' })[i]) for k = -2, 2 do dot(k * 2, -30 + 2 - math.abs(k), 0.9, 'FFFFFF') end
            if q[3] == 'sax' then F.flow({ 1, -33, 6, -31, 9, -18, 12, -11, 17, -14, 18, -22 }, gold, 3.2) oval(18.4, -24, 4.4, 2, gold) elseif q[3] == 'uke' then line({ -5, -18, 15, -30 }, '7A4424', 2.4) oval(-3, -18, 5, 4, 'C8803A') oval(-8, -15, 6, 5, 'C8803A') dot(-4, -17, 1.6, blk) else F.blob({ 6, -2, 4, -10, 8, -16, 6, -22, 12, -27, 18, -22, 16, -16, 20, -10, 18, -2 }, 'A85E2E') line({ 12, -26, 12, -46 }, '5A3018', 2.4) end end) end
        F.stamp(PAD - 2, 72, { size = 58, c = blk, c2 = 'C8284E', c3 = '3A2A30' }) at(60, 180, 0, 1, 1, function() poly({ -36, 14, 24, 14, 38, 8, 34, 2, 12, 0, -8, -20, -26, -26, -34, -18 }, blk, 0) F.blob({ -30, 12, -34, -12, -26, -20, -18, -10, 0, 2, 24, 4, 30, 10, 26, 13, -6, 13, -20, 2, -24, 13 }, 'C8284E') line({ -30, -4, -30, 13 }, 'C8284E', 2.4) end)
    end, paper = F.fade('FFF6EE', 'FBE6DC'),
}
