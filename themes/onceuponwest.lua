-- Once Upon a Time in the West (1968): ıssız istasyon, yel değirmeni, uzun paltolar, mızıka
local _ENV = F.env()
local dust, rust, ink = hex('EBC58C'), hex('B5542A'), hex('3A1F12')
theme {
    font = 'Noto Serif Display', data = 'Lato',
    text = ink, dim = hex('7A5636'), label = hex('8E3D1A'), accent = hex('A8340F'), warn = hex('9A5200'), crit = hex('B01E10'),
    bars = { rust, hex('8A6A2E'), hex('5E7A7A'), hex('8A5A6A'), hex('C2431C') }, net = { hex('5E7A7A'), rust },
    names = { system = 'Cattle Corner Station', net = 'Morton Railroad', io = 'Sweetwater Well', proc = 'Three Men Waiting', weather = 'Monument Valley' },
    title_h = 27, title = function(y, name, note) text(name, PAD, y + 16, 17, hex('8E3D1A'), 'l', true) if note then text(note, W - PAD, y + 16, 10.5, hex('7A5636'), 'r', false, 'Lato') end rect(PAD, y + 21.5, W - 2 * PAD, 1.2, ink) rect(PAD, y + 25, W - 2 * PAD, 1.2, ink) for i = 0, 31 do rect(PAD + 3 + i * 12, y + 20.5, 3, 6.6, hex('7A4A2A'), 0.8) end end,
    -- mızıka delikleri
    bar = function(x, y, w, h, pct, c, ghost)
        rrect(x, y, w, h, 3, hex('A08A6A')) rect(x + 2, y + 1.2, w - 4, 1.4, hex('F6E6C6'), 0.7) local n = (w - 6) // 8 local s = (w - 6) / n
        for i = 0, n - 1 do local p = (i + 0.5) / n * 100 rect(x + 3.5 + i * s, y + 3.6, s - 2, h - 5.4, p <= pct and c or p <= ghost and c or ink, p <= pct and 1 or p <= ghost and 0.5 or 0.75) end
    end,
    clip = true, header_h = 194,
    header = function()
        grad(0, 0, W, 194, { { 0, hex('E9A24E') }, { 1, hex('F6DDA8') } }) dot(236, 60, 24, hex('FFF3CC')) glow(236, 60, 90, hex('FFF3CC'), 0.8)
        for _, q in ipairs({ { 176, 40, 58 }, { 300, 52, 72 }, { 130, 24, 34 } }) do poly({ q[1] - 10, 152, q[1], 152 - q[3], q[1] + q[2], 152 - q[3], q[1] + q[2] + 12, 152 }, hex('C9743C'), 0.75) end
        rect(0, 150, W, 44, hex('D69A5A')) poly({ 214, 150, 218, 150, 330, 194, 300, 194 }, hex('6A3E22')) poly({ 224, 150, 227, 150, 392, 194, 372, 194 }, hex('6A3E22')) for i = 0, 7 do local k = (i / 7) ^ 2 line({ 212 + k * 84, 151 + k * 42, 228 + k * 164, 151 + k * 42 }, hex('4A2A18'), 1 + k * 4) end
        for i = 0, 3 do line({ 372 + (i % 2) * 22 - i // 2 * 0, 150, 380 + i % 2 * 6, 52 }, ink, 2) end line({ 374, 124, 392, 98, 376, 98, 392, 124 }, ink, 1) at(383, 48, second() / 60 * 6 * math.pi, 1, 1, function() for i = 0, 11 do at(0, 0, i * math.pi / 6, 1, 1, function() poly({ -1.4, -5, -4.4, -26, 4.4, -26, 1.4, -5 }, ink) end) end end) line({ 383, 48, 414, 42 }, ink, 2) poly({ 406, 34, 420, 32, 420, 50, 408, 48 }, ink)
        for i, q in ipairs({ { 262, 166, 1.35 }, { 226, 158, 0.95 }, { 306, 176, 1.75 } }) do poly({ q[1], q[2], q[1] - 30 * q[3], q[2] + 6 * q[3], q[1] - 26 * q[3], q[2] + 8 * q[3] }, ink, 0.25) F.man(q[1], q[2], q[3], hex('24120A'), { coat = true, hat = true }) end
        F.stamp(PAD - 2, 72, { size = 60, c = ink, c2 = hex('8E2E10'), sub = 'Noto Serif Display' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, dust }, { 1, hex('D9A768') } }) local r = random(15) for i = 1, 110 do dot(r(0, W), r(194, h), r(0.4, 1.1), ink, 0.22) end end,
}
