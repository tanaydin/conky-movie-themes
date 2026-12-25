-- Modern Times (1936): dev dişliler, fabrika saati, iki İngiliz anahtarı; sessiz film ara yazısı
local _ENV = F.env()
local white, grey, black = hex('F1EFE8'), hex('A3A19A'), hex('0F0F0F')
local function gear(x, y, r, n, c, hole, a) at(x, y, a, 1, 1, function() for i = 0, n - 1 do at(0, 0, i * 2 * math.pi / n, 1, 1, function() poly({ -r * 0.13, -r * 0.9, -r * 0.08, -r * 1.14, r * 0.08, -r * 1.14, r * 0.13, -r * 0.9 }, c) end) end dot(0, 0, r, c) for i = 0, 4 do local q = i * 1.2566 dot(math.cos(q) * r * 0.58, math.sin(q) * r * 0.58, r * 0.2, hole) end dot(0, 0, r * 0.2, hole) dot(0, 0, r * 0.09, c) end) end
theme {
    font = 'URW Bookman', data = 'Liberation Sans', radius = 2,
    text = white, dim = grey, label = white, accent = hex('FFFFFF'), warn = hex('E8C89A'), crit = hex('F08A78'),
    bars = { white, hex('CFCDC6'), hex('B0AEA6'), hex('8E8C86'), hex('DCD6C6') }, net = { white, hex('8E8C86') },
    names = { system = 'Electro Steel Corp.', net = 'The President Speaks', io = 'Conveyor Belt', proc = 'Workers', weather = 'Along the Road' },
    core = function(i) return 'Shift ' .. i end, title_h = 27,
    title = function(y, name, note) frame(PAD - 6, y + 1, W - 2 * PAD + 12, 21, 2, white, 1.6) frame(PAD - 3, y + 4, W - 2 * PAD + 6, 15, 1, white, 0.6) text(name, PAD + 4, y + 16, 13, white, 'l', true, nil, true) if note then text(note, W - PAD - 4, y + 15.5, 10, grey, 'r', false, 'Liberation Sans') end end,
    -- yürüyen bant: somunlar
    bar = function(x, y, w, h, pct, c, ghost)
        rect(x, y + h - 2.5, w, 2.5, hex('5A5A56')) local n = w // 10
        for i = 0, n - 1 do local p, X = (i + 0.5) / n * 100, x + 5 + i * w / n if p <= pct or p <= ghost then F.star(X, y + 4.2, 4.4, c, p <= pct and 1 or 0.4, 6, 0.88, 0) dot(X, y + 4.2, 1.6, black) else dot(X, y + 6.4, 0.9, grey, 0.5) end end
    end,
    clip = true, header_h = 196,
    header = function()
        grad(0, 0, W, 196, { { 0, hex('8E8C86') }, { 1, hex('D8D5CC') } }) local a = second() / 60 * 2 * math.pi
        gear(330, 116, 66, 18, hex('2A2A29'), hex('BDBAB1'), a * 2) gear(228, 150, 34, 9, hex('454442'), hex('C6C3BA'), -a * 4 + 0.2) gear(396, 34, 30, 8, hex('454442'), hex('A6A39B'), -a * 4.5) gear(252, 44, 24, 8, hex('5E5C58'), hex('A6A39B'), a * 3)
        at(330, 62, -0.25, 1, 1, function() F.blob({ -26, 6, -30, -4, -8, -9, 16, -7, 34, 0, 28, 6 }, black) dot(-36, -5, 7, hex('EFEDE6')) F.blob({ -43, -4, -44, -13, -34, -14, -30, -8, -36, -11 }, black) line({ 30, 2, 46, 8 }, black, 4) line({ -20, -6, -34, -24 }, black, 3.4) line({ -10, -6, 0, -26 }, black, 3.4) for _, q in ipairs({ { -36, -28 }, { 2, -30 } }) do line({ q[1], q[2], q[1] - 3, q[2] - 10 }, hex('5A5A56'), 3) ring(q[1] - 4, q[2] - 14, 4, hex('5A5A56'), 2.4, 1, -0.9, 3.9) end end)
        rect(0, 182, W, 14, black) for i = 0, 21 do dot(i * 20 + (second() * 5) % 20, 189, 3.6, hex('6A6864')) end
        F.stamp(PAD - 2, 72, { size = 56, c = black, c3 = hex('2A2A29'), sub = 'URW Bookman', tail = ' on the line' })
    end,
    paper = function(h) rect(0, 0, W, h, black) end,
    overlay = function(h) local r = random(second() + 5) for i = 1, 3 do local x = r(0, W) rect(x, 0, 0.7, h, white, 0.10) end for i = 1, 14 do dot(r(0, W), r(0, h), r(0.4, 1.3), white, 0.3) end end,
}
