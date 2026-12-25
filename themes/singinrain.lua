-- Singin' in the Rain (1952): sokak lambası, şemsiye, sarı yağmurluklar, su birikintileri
local _ENV = F.env()
local yellow, blue, navy, pink, cream = hex('FFD23A'), hex('6FA8E0'), hex('1B2A4E'), hex('F58AA8'), hex('FFF6DE')
local function umb(x, y, s, c, rot) at(x, y, rot or 0, s, s, function() F.wedge(0, 0, 15, math.pi, 2 * math.pi, c) for i = -1, 1 do F.wedge(i * 10, 0, 5, math.pi, 2 * math.pi, navy, 0) end line({ 0, -17, 0, 13 }, cream, 1.3) curve(0, 13, 0, 18, 5, 18, 5, 13, cream, 1.3) for i = -1, 1, 2 do curve(0, -15, i * 6, -11, i * 6, -4, i * 5, 0, navy, 0.7, 0.4) end end) end
theme {
    font = 'League Spartan', data = 'Lato', radius = 12,
    text = cream, dim = hex('9DB4DC'), label = yellow, accent = yellow, warn = hex('FFB04A'), crit = hex('FF8472'),
    bars = { yellow, blue, pink, hex('A9A0E8'), hex('FF9A5A') }, net = { blue, pink },
    names = { system = 'Monumental Pictures', net = 'Sound on Set', io = 'The Dancing Cavalier', proc = 'Make ’Em Laugh', weather = 'What a Glorious Feeling' },
    title_h = 26, title = function(y, name, note, i) umb(PAD + 7, y + 12, 0.56, ({ yellow, pink, blue })[i % 3 + 1], -0.2) text(name, PAD + 23, y + 16, 15, cream, 'l', true) if note then text(note, W - PAD, y + 15, 10.5, hex('9DB4DC'), 'r', false, 'Lato') end for k = 0, 2 do F.flow({ PAD + 23 + k * 9, y + 21 + k * 1.6, W / 2, y + 22 + k * 1.6, W - PAD - k * 18, y + 21 + k * 1.6 }, blue, 0.9, 0.8 - k * 0.25) end end,
    -- yağmur damlaları
    bar = F.cells(8, function(x, y, h, c, a, i) local o = i % 2 * 1.6 F.blob({ x + 3.4, y + o - 0.6, x + 6, y + 5.6 + o, x + 3.4, y + 8.6 + o, x + 0.8, y + 5.6 + o }, c, a) if a == 1 then dot(x + 2.7, y + 6 + o, 0.8, cream, 0.8) end end, hex('32467A'), 0.99),
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, hex('14204A') }, { 1, hex('4A6AA8') } }) for i, c in ipairs({ '3A4E8A', '6A4A7A', '2E5A86', '5A4A8A' }) do local x = 158 + (i - 1) * 68 rect(x, 34 + i % 2 * 12, 66, 136, hex(c)) rect(x + 8, 108, 50, 44, hex('FFE7A0'), 0.85) for k = 0, 3 do poly({ x + 5 + k * 14, 98, x + 19 + k * 14, 98, x + 19 + k * 14, 110, x + 5 + k * 14, 110 }, k % 2 == 0 and pink or cream) end for k = 0, 1 do rect(x + 13 + k * 26, 58 + i % 2 * 8, 14, 22, k == i % 2 and hex('FFE7A0') or navy, 0.8) end end
        rect(0, 166, W, 36, hex('2A3A6A')) rect(0, 164, W, 4, hex('8FA4D0')) for _, q in ipairs({ { 230, 186, 42 }, { 350, 190, 52 }, { 80, 188, 38 } }) do oval(q[1], q[2], q[3], 6, hex('8FC0F0'), 0.6) ring(q[1], q[2], 0.1, cream, 0.1) end
        rect(287, 58, 5, 112, hex('0E1530')) rrect(280, 162, 19, 8, 2, hex('0E1530')) poly({ 278, 54, 301, 54, 297, 28, 282, 28 }, cream) poly({ 275, 28, 304, 28, 289.5, 17 }, hex('0E1530')) glow(289, 42, 90, hex('FFEFB0'), 0.75)
        at(289, 132, 0, 1.3, 1.3, function() local c = hex('0A1024') F.blob({ 2, 2, 4, -18, 12, -24, 20, -18, 14, 2 }, c) dot(18, -29, 4.6, c) oval(20, -32, 9, 1.8, c, 1, 0.2) rrect(14, -38.6, 9, 6, 2, c) line({ 5, -17, -2, -22 }, c, 3) line({ 16, -17, 32, -24 }, c, 3) line({ 6, 0, 1, 16, 1, 24 }, c, 4) line({ 11, 0, 22, 10, 30, 22 }, c, 4) end) umb(346, 98, 1.5, pink, 0.9)
        for i, q in ipairs({ { 198, 0.95 }, { 222, 1.02 } }) do F.man(q[1], 184, q[2], yellow, { dress = true }) umb(q[1] + 4, 142 - i * 2, 1, i == 1 and blue or cream, 0.06) end
        F.stamp(PAD - 2, 74, { size = 58, c = cream, c2 = yellow, c3 = hex('DCE7FA'), sub = 'Lato', tail = ', still dancing' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('22336A') }, { 1, hex('121B3A') } }) end,
    overlay = function(h) local r = random(second() + 21) for i = 1, 60 do local x, y = r(0, W), i < 40 and r(0, 196) or r(200, h) local l = r(7, 16) line({ x, y, x - l * 0.25, y + l }, hex('CFE4FF'), 0.8, i < 40 and 0.45 or 0.14) end end,
}
