-- Judgment at Nuremberg (1961): terazi, yargıç kürsüsü, kulaklıklar, ışıklı ikaz lambaları
local _ENV = F.env()
local gold, oak = 'DDBC78', '5E4632'
theme {
    font = 'C059', data = 'Liberation Sans', radius = 2,
    text = 'F0EBDF', dim = 'A79E8F', label = gold, accent = 'FFE4A4', warn = 'E6A650', crit = 'EA6E56',
    bars = { gold, 'A2B2B8', 'C8794A', '8E877C', 'D85A44' }, net = { 'A2B2B8', gold },
    names = { system = 'The Tribunal', net = 'Simultaneous Interpretation', io = 'Exhibits', proc = 'On the Bench', weather = 'Nuremberg, 1948' }, title_h = 28,
    title = function(y, name, note) text(name, PAD, y + 16, 16.5, gold, 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, 'A79E8F', 'r', false, 'Liberation Sans') end rect(PAD, y + 21, F.INNER, 4, oak) rect(PAD, y + 21, F.INNER, 1, gold) end,
    -- kanun ciltleri
    bar = F.cells(7, function(x, y, h, c, a, i) local k = i * 3 % 4 * 0.6 rect(x, y + k, 5.8, h - k, c, a) rect(x, y + k + 2, 5.8, 0.9, 'FFE4A4', a * 0.8) rect(x, y + h - 2.6, 5.8, 0.9, 'FFE4A4', a * 0.8) end, '4A443A'),
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '4A3828' }, { 1, '2A1F16' } }) for i = 0, 6 do rect(178 + i * 38, 0, 34, 138, '6A4E36') F.frame(182 + i * 38, 8, 26, 122, 0, '4E3A28', 1.6) end for i, x in ipairs({ 194, 400 }) do rect(x - 14, 18, 28, 84, 'E9E4D4') grad(x - 14, 18, 28, 84, { { 0, 'FFFFFF', 0.7 }, { 1, 'FFFFFF', 0 } }) poly({ x - 14, 102, x + 14, 102, x + (i == 1 and 70 or -10), 202, x + (i == 1 and 10 or -70), 202 }, 'FFF2D0', 0.12) end
        local s = math.sin(second() * 0.5) * 0.09 at(298, 26, 0, 1, 1, function() rect(-2.4, 0, 4.8, 92, gold) dot(0, -4, 5.4, gold) at(0, 6, s, 1, 1, function() rrect(-62, -2.4, 124, 4.8, 2.4, gold) for _, q in ipairs({ -60, 60 }) do at(q, 0, -s, 1, 1, function() line({ 0, 0, -20, 42 }, 'F0DCA8', 1.2) line({ 0, 0, 20, 42 }, 'F0DCA8', 1.2) F.wedge(0, 42, 22, 0, math.pi, gold) end) end end) rrect(-20, 90, 40, 7, 3, gold) end)
        rect(186, 138, 226, 64, oak) rect(180, 132, 238, 9, '7E5E42') for i = 0, 2 do F.man(236 + i * 62, 146, 1.05, '14100C', { coat = true }) dot(236 + i * 62, 146 - 37, 4.6, 'D8AE88') F.frame(212 + i * 62, 150, 48, 42, 0, '46331F', 1.6) end rect(180, 132, 238, 9, '7E5E42') dot(200, 127, 4, 'E8B83A', second() % 4 < 2 and 1 or 0.35) dot(212, 127, 4, 'D8402E', second() % 4 < 2 and 0.35 or 1)
        F.stamp(PAD - 2, 72, { size = 58, c = 'F4EEDF', c2 = gold, c3 = 'E4DCCB' }) at(50, 168, 0, 1, 1, function() ring(0, 0, 19, 'A2B2B8', 3, 1, math.pi, 2 * math.pi) rrect(-25, -3, 11, 19, 4, 'A2B2B8') rrect(14, -3, 11, 19, 4, 'A2B2B8') F.flow({ 20, 16, 24, 26, 60, 18, 104, 26 }, 'A2B2B8', 1.4) end)
    end, paper = F.fade('362A20', '18120D'),
}
