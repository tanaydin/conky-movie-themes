-- Rashomon (1950): sağanak altında yıkık kapı, dört farklı anlatı, ormandan süzülen güneş, hançer
local _ENV = F.env()
local ink, fog = '171612', 'CFCAB8'
theme {
    font = 'Noto Serif CJK JP', data = 'Lato', radius = 1,
    text = 'ECE7DA', dim = 'A19B8B', label = 'D6CBAA', accent = 'FFECC0', warn = 'DCA45A', crit = 'E46E56',
    bars = { 'D6CBAA', 'A5AEA8', 'C49C6A', '868272', 'CC6C48' }, net = { 'A5AEA8', 'C49C6A' },
    names = { system = '羅生門  Rashōmon', net = '証言  Four Testimonies', io = '短刀  The Dagger', proc = '証人  Witnesses', weather = '豪雨  Downpour' },
    core = function(i) return ({ 'Bandit', 'Wife', 'Samurai', 'Monk' })[i] or 'Core ' .. i end, title_h = 27, graph = area_graph,
    title = function(y, name, note) text(name, PAD, y + 15.5, 14, 'ECE7DA', 'l', true) if note then text(note, W - PAD, y + 15, 10.5, 'A19B8B', 'r', false, 'Lato') end for i = 0, 3 do rect(PAD + i * 95, y + 21, 91, 1.6, 'D6CBAA', 1 - i * 0.24) end end,
    -- aynı olay dört ayrı uzunlukta
    bar = function(x, y, w, h, pct, c, ghost) for k = 0, 3 do local Y, f = y + 0.8 + k * 2.7, ({ 1, 0.93, 1.04, 0.88 })[k + 1] rect(x, Y, w, 1.7, '4A463B') if ghost > pct then rect(x, Y, w * math.min(100, ghost) / 100, 1.7, c, 0.35) end rect(x, Y, math.min(w, w * pct / 100 * f), 1.7, c, 1 - k * 0.17) end end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '7E7C70' }, { 1, fog } }) F.hills(781, 142, 10, 204, 'A8A492', 1, 40, true) rect(0, 180, W, 24, '4A463B')
        for _, x in ipairs({ 214, 262, 330, 382 }) do rect(x, 92, 13, 92, ink) rect(x - 4, 180, 21, 6, ink) end rect(196, 104, 214, 9, ink) rect(204, 122, 196, 6, ink) F.blob({ 170, 98, 196, 74, 226, 60, 300, 54, 372, 58, 400, 74, 430, 96, 370, 86, 300, 84, 230, 86 }, ink) F.blob({ 214, 60, 236, 40, 300, 32, 366, 40, 384, 60, 300, 52 }, ink) rect(232, 30, 134, 7, ink) for i = 0, 12 do line({ 212 + i * 15, 82, 220 + i * 13.4, 42 }, '4A463B', 1) end poly({ 330, 28, 384, 28, 376, 52, 352, 60, 340, 44 }, fog) line({ 336, 34, 372, 56 }, ink, 2) line({ 352, 30, 350, 60 }, ink, 2) rect(270, 38, 54, 22, ink) F.frame(270, 38, 54, 22, 0, 'D6CBAA', 1) text('門生羅', 297, 54, 13, 'D6CBAA', 'c', true, 'Noto Serif CJK JP')
        for i, q in ipairs({ { 284, 0.85 }, { 306, 0.95 }, { 360, 0.8 } }) do F.man(q[1], 186, q[2], i == 1 and '6A6454' or '33302A', { coat = true }) end F.flame(320, 184, 0.5) for i = 0, 6 do oval(184 + i * 38, 190 + i % 2 * 7, 16, 2.4, fog, 0.4) end
        F.rain(90, 'FFFFFF', 0.55, 0, 204, 0.12) for i = 0, 11 do local x = 180 + i * 21 line({ x, 92, x - 1, 104 + (second() + i) % 4 * 14 }, 'FFFFFF', 1, 0.6) end
        F.veil('A09D8E', 196, 180, 0.9) F.stamp(PAD - 2, 72, { size = 56, c = ink, c2 = '7E2A18', c3 = ink, sub = 'Noto Serif CJK JP' })
    end, paper = F.fade('302E27', '141310'),
}
