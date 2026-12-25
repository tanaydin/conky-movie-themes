-- All About Eve (1950): sahne perdesi, ödül heykeli, makyaj aynası ampulleri, güller
local _ENV = F.env()
local wine, gold, cream = '7A1E2E', 'E8C46E', 'F8EBD2'
theme {
    font = 'Noto Serif Display', data = 'Lato', radius = 6,
    text = cream, dim = 'BC9C94', label = gold, accent = 'FFE2A0', warn = 'EDA84E', crit = 'FF7A68',
    bars = { gold, 'D85A6A', 'D9CDBE', '9C8480', 'EC8A54' }, net = { 'D9CDBE', 'D85A6A' },
    names = { system = 'The Sarah Siddons Society', net = 'Backstage Whispers', io = 'The Dressing Room', proc = 'Understudies', weather = 'A Bumpy Night' }, title_h = 28,
    title = function(y, name, note) text(name, PAD, y + 17, 18, gold, 'l', true) if note then text(note, W - PAD, y + 16, 10.5, 'BC9C94', 'r', false, 'Lato') end for i = 0, 18 do F.wedge(PAD + 10 + i * 20, y + 21, 10, 0, math.pi, i % 2 == 0 and '9A2A3C' or '7A1E2E') end rect(PAD, y + 20.4, F.INNER, 1.2, gold) end, note_y = 16,
    -- ayna ampulleri
    bar = F.cells(9, function(x, y, h, c, a, i) if a == 1 then glow(x + 4, y + h / 2, 7, c, 0.55) end dot(x + 4, y + h / 2, 3.4, c, a) if a == 1 then dot(x + 4, y + h / 2, 1.8, 'FFFBEA') end end, '6E4248', 0.99),
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, '2A0E16') poly({ 300, 6, 210, 190, 400, 190 }, 'FFE9B8', 0.22) rect(0, 182, W, 22, '5A3424') oval(304, 186, 74, 9, 'FFE9B8', 0.5)
        for i = 0, 5 do F.blob({ 168 + i * 12, -4, 182 + i * 12, -4, 180 + i * 11 - i * i, 100, 176 + i * 7, 186, 164 + i * 7, 186, 168 + i * 11 - i * i, 100 }, i % 2 == 0 and '9A2A3C' or wine) F.blob({ 428 - i * 12, -4, 414 - i * 12, -4, 416 - i * 11 + i * i, 100, 420 - i * 7, 186, 432 - i * 7, 186, 428 - i * 11 + i * i, 100 }, i % 2 == 0 and '9A2A3C' or wine) end for i = 0, 5 do F.wedge(186 + i * 46, 0, 26, 0, math.pi, i % 2 == 0 and '9A2A3C' or '8A2434') end for i = 0, 27 do rect(166 + i * 10, 24 - math.abs(5 - (i % 5) * 2) * 1, 1.6, 7, gold) end
        at(304, 178, 0, 1.2, 1.2, function() rect(-24, -14, 48, 14, '3A2018') rect(-20, -20, 40, 7, gold) F.blob({ -14, -20, -10, -44, -7, -66, 0, -72, 7, -66, 10, -44, 15, -20 }, gold) dot(0, -80, 7.4, gold) line({ -7, -64, -17, -78, -10, -98 }, gold, 4.4) line({ 7, -64, 18, -54, 12, -44 }, gold, 4.4) F.star(-9, -106, 9, 'FFF2C0') for i = -1, 1 do F.flow({ i * 4, -62, i * 6, -42, i * 10, -21 }, 'B88E3E', 1.2) end end) glow(304, 100, 70, gold, 0.35)
        F.veil('4A1420', 200, 182, 0.9) F.stamp(PAD - 2, 72, { size = 60, c = cream, c2 = gold, c3 = cream, sub = 'Lato' }) for i = 0, 3 do local x, y = 36 + i * 21, 164 + i % 2 * 9 line({ x, y, 68, 200 }, '4A6A3E', 2.4) dot(x, y, 10, 'D8384E') ring(x, y, 6.4, '9A1E30', 1.4, 1, 0.4, 4.6) ring(x, y, 3, '9A1E30', 1.4, 1, 2, 6) end
    end, paper = F.fade('401420', '1E0A10'),
}
