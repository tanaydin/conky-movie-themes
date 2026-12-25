-- Toy Story 3 (2010): kreş duvarı, gökkuşağı, karton kutu, el izleri, el ele oyuncaklar
local _ENV = F.env()
local red, orange, yellow, green, blue, purple, ink = hex('E8503E'), hex('F2902E'), hex('F2BC1E'), hex('4EA85A'), hex('3E86D0'), hex('8E62C0'), hex('3A2E4A')
local RB = { red, orange, yellow, green, blue, purple }
local function hand(x, y, s, c, a, rot) at(x, y, rot or 0, s, s, function() oval(0, 0, 8, 7.4, c, a) for i = 0, 3 do local q = -2.25 + i * 0.44 oval(math.cos(q) * 14, math.sin(q) * 14.5, 2.7, 6.4, c, a, q + math.pi / 2) end oval(10.6, -1, 2.7, 5.4, c, a, 1.0) end) end
theme {
    font = 'Quicksand', data = 'Ubuntu', radius = 14,
    text = ink, dim = hex('7E7290'), label = hex('2E6AB0'), accent = hex('C83424'), warn = hex('A86000'), crit = hex('C8281E'),
    bars = { red, blue, green, purple, orange }, net = { blue, orange },
    names = { system = 'Sunnyside Daycare', net = 'Tin-Can Telephone', io = 'Attic Box', proc = 'Caterpillar Room', weather = 'So Long, Partner' },
    title_h = 27, title = function(y, name, note, i) hand(PAD + 7, y + 14, 0.62, RB[i], 1, -0.15) text(name, PAD + 23, y + 16.5, 16, RB[i], 'l', true) if note then text(note, W - PAD, y + 16, 10.5, hex('7E7290'), 'r') end end,
    -- mum boya
    bar = function(x, y, w, h, pct, c, ghost)
        rrect(x, y + 1, w, h - 2, 4, hex('EDE2D2')) if ghost > pct then rrect(x, y + 1, w * ghost / 100, h - 2, 4, c, 0.3) end local l = math.max(16, w * pct / 100) rrect(x, y + 1, l - 6, h - 2, 1.6, c) poly({ x + l - 6.6, y + 2, x + l - 1, y + 4, x + l - 1, y + h - 4, x + l - 6.6, y + h - 2 }, c) rect(x + 3, y + 1, 1.6, h - 2, ink, 0.4) rect(x + l - 11, y + 1, 1.6, h - 2, ink, 0.4) if l > 30 then F.flow({ x + 8, y + 5.5, x + 11, y + 3.8, x + 14, y + 7, x + 17, y + 5.5 }, hex('FFFFFF'), 1, 0.8) end
    end,
    clip = true, header_h = 202,
    header = function()
        rect(0, 0, W, 202, hex('FBEFC8')) for i, c in ipairs(RB) do ring(300, 156, 118 - i * 11, c, 11.4, 1, math.pi, 2 * math.pi) end for _, x in ipairs({ 192, 408 }) do for _, q in ipairs({ { -12, 2, 11 }, { 2, -5, 14 }, { 15, 2, 11 } }) do dot(x + q[1], 152 + q[2], q[3], hex('FFFFFF')) end end rect(0, 162, W, 40, hex('8CC46A')) for i = 0, 20 do F.star(i * 21 + 6, 164, 6, hex('8CC46A'), 1, 3, 0.5) end
        rect(258, 118, 86, 62, hex('D0A068')) rect(258, 118, 86, 5, hex('B4844E')) poly({ 258, 118, 236, 104, 244, 98, 268, 116 }, hex('BE8E56')) poly({ 344, 118, 366, 104, 358, 98, 334, 116 }, hex('BE8E56')) text('ANDY', 301, 157, 20, ink, 'c', true) F.flow({ 272, 166, 296, 163, 330, 166 }, ink, 1.6)
        F.star(284, 108, 13, yellow) dot(306, 112, 12, blue) dot(302, 108, 2.4, hex('FFFFFF')) rrect(318, 94, 14, 26, 6, green) dot(325, 94, 7, hex('F6C9A0'))
        for i, q in ipairs({ { 196, orange }, { 216, purple }, { 236, green }, { 366, red }, { 386, blue }, { 406, orange } }) do F.man(q[1], 194, 0.72 + i % 3 * 0.08, q[2]) end for _, q in ipairs({ { 200, 212 }, { 220, 232 }, { 370, 382 }, { 390, 402 } }) do line({ q[1], 176, (q[1] + q[2]) / 2, 180, q[2], 176 }, ink, 1.6, 0.6) end
        F.stamp(PAD - 2, 70, { size = 56, c = blue, c2 = red, c3 = ink, day = 18 }) for i = 0, 3 do hand(36 + i * 42, 182, 0.8, RB[i + 1], 0.9, -0.2 + i * 0.13) end
    end,
    paper = function(h) rect(0, 0, W, h, hex('FFF9EA')) local r = random(81) for i = 1, 9 do hand(r(30, W - 30), r(240, h - 20), r(1.3, 2.2), RB[i % 6 + 1], 0.07, r(-0.6, 0.6)) end end,
}
