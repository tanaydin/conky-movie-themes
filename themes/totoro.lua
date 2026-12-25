-- My Neighbor Totoro (1988): yağmurlu durak, yaprak şemsiye, is perileri, kâfur ağacı, meşe palamudu
local _ENV = F.env()
local moss, night, cream, grey = '4E8A4A', '1E3A3E', 'F6F2DC', '7E8C8E'
local function soot(x, y, s) for i = 0, 9 do local a = i * 0.628 line({ x, y, x + math.cos(a) * 9 * s, y + math.sin(a) * 9 * s }, '1A1C1E', 1.3) end dot(x, y, 6 * s, '1A1C1E') dot(x - 2 * s, y - s, 1.9 * s, 'FFFFFF') dot(x + 2.4 * s, y - s, 1.9 * s, 'FFFFFF') dot(x - 2 * s, y - s, 0.8 * s, '1A1C1E') dot(x + 2.4 * s, y - s, 0.8 * s, '1A1C1E') end
theme {
    font = 'Quicksand', data = 'Noto Serif CJK JP', radius = 15,
    text = cream, dim = 'A0BCA4', label = 'BCE08A', accent = 'FFE48A', warn = 'FFB450', crit = 'FF8C70',
    bars = { '8ED06A', 'F2C85A', '7EC0D0', '94A89A', 'F09A5A' }, net = { '7EC0D0', '8ED06A' },
    names = { system = 'The Camphor Tree', net = 'Catbus Route', io = 'Acorn Pouch', proc = 'Soot Sprites', weather = 'Rain at the Bus Stop' }, title_h = 27,
    title = F.icon_title(function(x, y, i) if i % 2 == 1 then soot(x, y, 0.95) else oval(x, y + 2, 5, 6.4, 'C8904E') F.wedge(x, y - 1, 6.4, math.pi, 2 * math.pi, '6E4A2A') line({ x, y - 7, x + 1, y - 10 }, '6E4A2A', 1.6) end end, cream, { size = 16, rule = '4E7A5A' }),
    -- meşe palamutları
    bar = F.cells(9, function(x, y, h, c, a) oval(x + 3.8, y + 6.4, 3.4, 4.4, c, a) F.wedge(x + 3.8, y + 4.6, 4.2, math.pi, 2 * math.pi, a == 1 and '8E6238' or c, a) if a == 1 then dot(x + 2.8, y + 6.6, 0.9, 'FFFFFF', 0.7) end end, '35584A', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, night }, { 1, '4E7A6A' } }) for i = 0, 6 do F.tree(176 + i * 42, 186, 2.3 + i % 2 * 0.5, '16302C', i % 2 == 0 and '1E4238' or '24503E') end rect(0, 182, W, 22, '5E6A4E') oval(306, 190, 100, 8, '8EA080', 0.7) rect(398, 88, 4.4, 98, '8E7250') dot(400, 86, 14, 'D8483A') dot(400, 86, 10.4, cream) text('バス', 400, 90, 8, '1E3A3E', 'c', true, 'Noto Serif CJK JP') rrect(388, 110, 24, 20, 2, cream) for i = 0, 2 do rect(391, 114 + i * 5, 18, 1.4, grey) end glow(400, 60, 50, 'FFE9A0', 0.6)
        at(324, 188, 0, 1, 1, function() F.blob({ -46, 0, -50, -34, -42, -72, -24, -98, 0, -104, 24, -98, 42, -72, 50, -34, 46, 0, 0, 6 }, grey) F.blob({ -20, -96, -27, -118, -19, -132, -11, -116, -11, -98 }, grey) F.blob({ 20, -96, 27, -118, 19, -132, 11, -116, 11, -98 }, grey) oval(0, -32, 36, 34, 'E9E6CE') for j = 0, 1 do for i = 0, 3 - j do F.wedge(-18 + i * 12 + j * 6, -44 + j * 11, 5, math.pi, 2 * math.pi, grey) end end for _, x in ipairs({ -17, 17 }) do dot(x, -84, 6.4, 'FFFFFF') dot(x, -84, 2.8, '1A1C1E') end oval(0, -80, 5, 3, '1A1C1E') for s = -1, 1, 2 do for k = 0, 2 do line({ s * 20, -74 + k * 3, s * 44, -78 + k * 6 }, '1A1C1E', 0.8) end end F.flow({ -9, -73, 0, -69, 9, -73 }, '1A1C1E', 1.2) F.blob({ -18, -104, -5, -112, 15, -109, 20, -102, 0, -101 }, '6EB84E') line({ 40, -54, 34, -66 }, grey, 10) end)
        local t = second() at(246, 188, 0, 1, 1, function() F.man(0, 0, 1.05, 'F2C85A', { dress = true, arm = { 6, -36 } }) dot(0, -40, 5.4, 'F6D0AC') F.blob({ -6, -39, -6, -46, 0, -49, 6, -46, 6, -39, 0, -43 }, '5A3420') F.man(-19, 0, 0.72, 'F09AAE', { dress = true }) line({ 7, -30, 7, -72 }, '3A2A20', 1.6) F.wedge(7, -64, 25, math.pi, 2 * math.pi, 'D8483A') for i = -1, 1 do F.wedge(7 + i * 16.6, -64, 8.3, math.pi, 2 * math.pi, 'A8302A') end end) for i = 0, 3 do soot(44 + i * 31, 188 - math.abs(math.sin(t + i)) * 8, 1.1) end
        F.rain(60, 'E3F4EE', 0.45, 0, 196, 0.06) F.veil('24443E', 176, 172, 0.55) F.stamp(PAD - 2, 72, { size = 58, c = cream, c2 = 'BCE08A', c3 = 'E9EED6', sub = 'Quicksand' })
    end, paper = F.fade('24443A', '10211E'),
}
