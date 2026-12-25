-- Braveheart (1995): sisli İskoç dağları, kılıç, mavi savaş boyası, devedikeni
local _ENV = F.env()
local woad, moss, mist, iron = hex('3F86D0'), hex('6E8A4E'), hex('D3DCD8'), hex('C4CCD0')
theme {
    font = 'P052', data = 'Lato', upper = true, radius = 3,
    text = hex('E9EEE6'), dim = hex('9CA99C'), label = hex('A8C8EC'), accent = hex('8FC0F5'), warn = hex('E8AC58'), crit = hex('F2705E'),
    bars = { woad, moss, iron, hex('A08E78'), hex('D8684A') }, net = { woad, moss },
    names = { system = 'The Highlands', net = 'Signal Fires', io = 'The Blacksmith', proc = 'Gathered Clans', weather = 'Scottish Weather' },
    core = function(i) return 'Clan ' .. i end, title_h = 27,
    title = function(y, name, note) for i = 0, 2 do F.flow({ PAD - 8, y + 6 + i * 5, PAD + 50, y + 4 + i * 5.4, PAD + 130, y + 7 + i * 4.8, PAD + 196 - i * 16, y + 5 + i * 5 }, woad, 4.6, 0.75) end text(name, PAD, y + 16, 15, hex('FFFFFF'), 'l', true) if note then text(note, W - PAD, y + 15, 9.5, hex('9CA99C'), 'r', false, 'Lato') end rect(PAD, y + 22.5, W - 2 * PAD, 0.8, iron, 0.4) end,
    -- iki elli kılıç
    bar = function(x, y, w, h, pct, c, ghost)
        local cy, l = y + h / 2, 22 + (w - 22) * pct / 100 rect(x + 21, cy - 0.4, w - 21, 0.8, iron, 0.35) if ghost > pct then rect(x + 21, cy - 1.8, (w - 21) * ghost / 100, 3.6, c, 0.35) end
        dot(x + 2.6, cy, 2.6, iron) rect(x + 4, cy - 1.4, 12, 2.8, hex('6A4A30')) for i = 0, 2 do rect(x + 6 + i * 3.6, cy - 1.4, 1, 2.8, hex('2A1A10')) end line({ x + 19.4, cy - 5, x + 17, cy, x + 19.4, cy + 5 }, iron, 2.2) dot(x + 19.6, cy - 5, 1.6, iron) dot(x + 19.6, cy + 5, 1.6, iron)
        poly({ x + 18, cy - 2.4, x + math.max(20, l - 5), cy - 1.9, x + l, cy, x + math.max(20, l - 5), cy + 1.9, x + 18, cy + 2.4 }, c) line({ x + 20, cy, x + math.max(21, l - 8), cy }, hex('FFFFFF'), 0.7, 0.6)
    end,
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, hex('7E929C') }, { 1, hex('DCE4E0') } }) for i, q in ipairs({ { 51, 78, 30, '93A5A6' }, { 52, 106, 24, '728A7E' }, { 53, 138, 16, '54705A' } }) do F.hills(q[1], q[2], q[3], 200, hex(q[4]), 1, 58, true) for k = 0, 5 do oval((k * 97 + i * 40 + second() * i * 0.7) % 520 - 50, q[2] + 24 + k % 2 * 6, 80, 8, hex('F0F4F2'), 0.28) end end
        F.hills(54, 170, 7, 200, hex('33462F'), 1, 50, true) for i, x in ipairs({ 214, 232, 252, 392, 408 }) do F.man(x, 176 + i % 2 * 4, 0.8, hex('1E2A1E')) line({ x + 6, 172, x + 9, 122 + i % 3 * 6 }, hex('1E2A1E'), 1.4) end
        at(322, 184, 0, 1, 1, function() F.man(0, 0, 1.95, hex('141C16'), { arm = { 13, -42 } }) poly({ -14, -34, 14, -34, 19, -10, -18, -8 }, hex('5A3A2E')) for i = 0, 3 do line({ -15 - i * 0.6, -29 + i * 6, 15 + i, -30 + i * 6 }, moss, 1, 0.8) end F.flow({ -8, -72, -15, -62, -11, -50 }, hex('2A1C14'), 5) line({ 25, -84, 30, -166 }, hex('EDF2F4'), 4.4) line({ 17, -86, 34, -84 }, hex('2A2A26'), 3.4) line({ 25, -84, 24, -70 }, hex('2A2A26'), 4) glow(29, -150, 22, hex('FFFFFF'), 0.7) end)
        at(372, 34, 0, 1, 1, function() poly({ -30, -16, 34, -20, 30, 20, -28, 18 }, woad) line({ -28, -14, 30, 18 }, hex('FFFFFF'), 5) line({ -26, 16, 32, -18 }, hex('FFFFFF'), 5) end) line({ 341, 14, 338, 178 }, hex('2A2A26'), 0.001, 0)
        F.stamp(PAD - 2, 72, { size = 58, c = hex('1C2A2E'), c2 = hex('1F5AA0'), c3 = hex('1C2A2E'), upper = true, sub = 'P052' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('2A3830') }, { 1, hex('151D1A') } }) for i = 0, 9 do rect(i * 46, 200, 12, h, hex('5E8A6A'), 0.045) rect(0, 200 + i * 90, W, 12, hex('5E8A6A'), 0.045) end end,
}
