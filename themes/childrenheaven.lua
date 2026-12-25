-- Children of Heaven (1997): pembe ayakkabı, süs havuzunda kırmızı balıklar, dar sokakta koşan kardeşler
local _ENV = F.env()
local pink, clay, pool, gold = 'F06A8A', 'D8A26E', '3EA8B8', 'F2BE4A'
local function shoe(x, y, s, f) at(x, y, 0, s * (f and -1 or 1), s, function() F.blob({ -17, 0, -18, -11, -11, -13, -4, -7, 8, -6, 18, -3, 19, 2, -16, 3 }, pink) rect(-17, 1.4, 35, 3, 'FFFFFF') F.flow({ -9, -11, -2, -15, 4, -7 }, 'D84A6E', 2) F.blob({ 5, -7, 1, -12, 6, -11 }, 'FFFFFF') F.blob({ 6, -7, 11, -12, 11, -7 }, 'FFFFFF') dot(6.4, -8, 1.7, gold) end) end
theme {
    font = 'Quicksand', data = 'Lato', radius = 12,
    text = '40302A', dim = '92796A', label = 'B84A22', accent = 'C8305A', warn = 'A65E00', crit = 'C8281E',
    bars = { pink, pool, 'E0A22A', '9A8A7C', 'D8703A' }, net = { pool, pink },
    names = { system = 'Third Place Prize', net = 'Notes in Class', io = 'The Cobbler', proc = 'The Long Race', weather = 'Alleys of Tehran' }, title_h = 27,
    title = F.icon_title(function(x, y) shoe(x + 1, y + 4, 0.52) end, '40302A', { size = 16, dx = 27, rule = 'E3BE94' }),
    -- art arda ayak izleri
    bar = F.cells(12, function(x, y, h, c, a, i) local o = i % 2 * 5 oval(x + 5.6, y + 3 + o, 3.4, 1.9, c, a) oval(x + 1.2, y + 3 + o, 1.6, 1.5, c, a) end, 'E9D5BA'),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '9AD4E2' }, { 1, 'FFF0CE' } }) for i, q in ipairs({ { 170, 0, 84, 150, clay }, { 340, 0, 90, 150, 'C98E5E' } }) do rect(q[1], 30 + i * 6, q[3], 140, q[5]) for j = 0, 8 do for k = 0, 4 do F.frame(q[1] + k * 18 - j % 2 * 9, 36 + i * 6 + j * 13, 17, 12, 0, 'A87248', 0.6, 0.5) end end end rrect(192, 82, 34, 74, 17, '2E7E8A') dot(204, 122, 2, gold) rrect(362, 70, 30, 40, 15, 'FFF6DC') rect(376, 70, 2, 40, 'A87248') rect(362, 90, 30, 2, 'A87248') for i = 0, 3 do F.blob({ 356 + i * 12, 116, 360 + i * 12, 106, 366 + i * 12, 116 }, i % 2 == 0 and '5E9A4A' or pink) end rrect(276, 84, 36, 74, 18, 'FFF6DC') dot(294, 66, 17, pool) rect(277, 66, 34, 12, pool) line({ 294, 49, 294, 38 }, gold, 1.8) rect(254, 104, 86, 46, 'E9C89A')
        rect(0, 150, W, 54, 'E9CFA4') local t = second() for i, q in ipairs({ { 268, 1.05, '3E6E9A' }, { 306, 0.9, pink } }) do at(q[1], 170, 0, q[2] * 1.15, q[2] * 1.15, function() local s = (t + i) % 2 == 0 and 1 or -1 line({ -1, -15, -8 * s, -8, -14 * s, -7 }, '40302A', 3.4) line({ 2, -15, 8 * s, -8, 7 * s, 0 }, '40302A', 3.4) if i == 2 then F.blob({ -8, -10, -6, -28, 0, -31, 6, -28, 9, -10 }, q[3]) dot(0, -36, 5, 'E8B48C') F.blob({ -7, -28, -7, -39, 0, -43, 7, -39, 7, -28, 4, -36, -4, -36 }, 'FFFFFF') else F.blob({ -6, -13, -6, -28, 0, -31, 7, -28, 6, -13 }, q[3]) dot(1, -36, 5, 'E8B48C') F.blob({ -5, -37, -4, -42, 5, -42, 6.6, -37, 0, -39 }, '2A1C14') end line({ 5, -26, 12, -20, 15, -26 }, q[3], 3) line({ -5, -26, -12, -20, -10, -14 }, q[3], 3) end) end
        oval(342, 184, 68, 17, 'FFF6DC') oval(342, 183, 61, 13, pool) oval(342, 181, 50, 9, '7ED0D8', 0.8) for i = 0, 5 do local a = i * 1.05 + t * 0.06 at(342 + math.cos(a) * 38, 183 + math.sin(a) * 7, math.sin(a) > 0 and 0 or 0, math.sin(a) > 0 and -1 or 1, 1, function() F.blob({ -6, 0, 0, -3, 7, 0, 0, 3 }, 'F0502E') poly({ -5, 0, -11, -3, -11, 3 }, 'F0502E') end) end
        F.veil('D6E9D8', 184, 150, 0.85) F.stamp(PAD - 2, 72, { size = 58, c = '40302A', c2 = 'C8305A', c3 = '40302A' }) shoe(48, 188, 1.25) shoe(108, 188, 1.25)
    end, paper = F.fade('FFF9EE', 'F9E8CF'),
}
