-- Pan's Labyrinth (2006): taş kemer, boynuzlu ağaç, ay, kız, periler, kum saati, adamotu
local _ENV = F.env()
local moss, gold, night = '4A6A5A', 'E8C46A', '0E1A20'
local function fairy(x, y, s) local f = second() % 2 * 2 glow(x, y, 12 * s, gold, 0.8) F.blob({ x, y, x + 7 * s, y - (6 + f) * s, x + 9 * s, y - 1 * s }, 'FFF2C8', 0.8) F.blob({ x, y, x - 7 * s, y - (6 + f) * s, x - 9 * s, y - 1 * s }, 'FFF2C8', 0.8) line({ x, y - 3 * s, x, y + 5 * s }, '8E6A2E', 1.6 * s) end
theme {
    font = 'P052', data = 'Lato', radius = 8,
    text = 'EAEEDC', dim = '94A596', label = gold, accent = 'FFE59A', warn = 'E8A650', crit = 'EE6A56',
    bars = { 'D8B45A', '7EB0A0', 'C8D0A0', '84907E', 'D86A4A' }, net = { '7EB0A0', 'D8B45A' },
    names = { system = 'The Underground Realm', net = 'Whispering Faun', io = 'Book of Crossroads', proc = 'Three Tasks', weather = 'Before the Full Moon' }, title_h = 28,
    title = function(y, name, note) text(name, PAD + 24, y + 16, 17, gold, 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, '94A596', 'r', false, 'Lato') end for i = 0, 3 do ring(PAD + 8, y + 11, 8 - i * 2.2, gold, 1, 1, i * 1.7, i * 1.7 + 5.2) end F.flow({ PAD + 24, y + 22, PAD + 120, y + 21, PAD + 240, y + 23, W - PAD - 14, y + 21.5, W - PAD - 4, y + 18, W - PAD - 1, y + 21, W - PAD - 7, y + 22 }, '7EB0A0', 1.2) end,
    -- kıvrılan kök ve yapraklar
    bar = function(x, y, w, h, pct, c, ghost) local function vine(L, col, a, lw) local p = {} for i = 0, L // 6 do p[#p + 1] = x + i * 6 p[#p + 1] = y + 5.5 + math.sin(i * 0.8) * 2 end if #p > 4 then F.flow(p, col, lw, a) end end vine(w, '43564A', 1, 1.2) if ghost > pct then vine(w * ghost / 100, c, 0.4, 1.6) end local l = w * pct / 100 vine(l, c, 1, 2.2) for i = 1, l // 12 do local X, s = x + i * 12 - 3, i % 2 == 0 and 1 or -1 F.blob({ X, y + 5.5, X + 3, y + 5.5 - 5 * s, X + 7, y + 5.5 - 5 * s, X + 5, y + 5.5 - 1 * s }, c) end end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '0E1E2C' }, { 1, '3E6A6A' } }) dot(304, 62, 36, 'F4F0D0') dot(293, 54, 6, 'DCD8B8') dot(314, 72, 8, 'DCD8B8') glow(304, 62, 100, 'F4F0D0', 0.5) F.stars(581, 40, 0, 0, W, 110, 'FFFFFF')
        F.blob({ 278, 210, 288, 140, 280, 104, 300, 112, 304, 96, 310, 112, 330, 104, 322, 140, 336, 210 }, night) for s = -1, 1, 2 do F.flow({ 304 + s * 12, 118, 304 + s * 44, 100, 304 + s * 74, 66, 304 + s * 66, 28, 304 + s * 38, 20, 304 + s * 30, 40, 304 + s * 44, 48 }, night, 10) F.flow({ 304 + s * 60, 90, 304 + s * 88, 78, 304 + s * 98, 52 }, night, 4) F.flow({ 304 + s * 72, 56, 304 + s * 92, 32 }, night, 3) end
        F.blob({ 291, 204, 292, 166, 304, 150, 316, 166, 318, 204 }, gold) glow(304, 180, 50, gold, 0.7) rect(0, 188, W, 16, '14241E') for i = 0, 1 do local x = i == 0 and 200 or 398 rect(x - 12, 126, 24, 66, '566A68') rect(x - 16, 118, 32, 9, '6E8480') for k = 0, 3 do ring(x, 150, 9 - k * 2.4, '2E403E', 1.2, 1, k, k + 5) end end F.man(304, 200, 0.95, '14241E', { dress = true })
        local t = second() for i, q in ipairs({ { 246, 122 }, { 356, 136 }, { 270, 152 } }) do fairy(q[1] + math.sin(t / 3 + i) * 7, q[2] + math.cos(t / 2 + i) * 6, 1) end F.veil('14283A', 196, 188, 0.55)
        F.stamp(PAD - 2, 72, { size = 60, c = 'F2F0DC', c2 = gold, c3 = 'DCE4D4' }) at(50, 170, 0, 1, 1, function() rect(-17, -28, 34, 4.4, '8E6A3A') rect(-17, 20, 34, 4.4, '8E6A3A') poly({ -13, -23, 13, -23, 1.6, -2, 13, 20, -13, 20, -1.6, -2 }, 'DCEAE4', 0.35) poly({ -7, -13, 7, -13, 0, -2 }, gold) line({ 0, -2, 0, 14 }, gold, 1.2) F.blob({ -11, 20, -5, 13, 0, 11, 5, 13, 11, 20 }, gold) end) at(108, 192, 0, 1, 1, function() F.blob({ -10, 0, -11, -16, -5, -26, 5, -26, 11, -16, 10, 0, 3, -5, -3, -5 }, 'A87E52') for i = -2, 2 do F.blob({ 0, -24, i * 6 - 3, -34, i * 9, -42 + math.abs(i) * 3, i * 6 + 3, -33 }, '6EA05A') end dot(-3.4, -17, 1.1, night) dot(3.4, -17, 1.1, night) end)
    end, paper = F.fade('22342F', '0C1514'),
}
