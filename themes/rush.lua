-- Rush (2013): iki rakip Formula 1 aracı, yağmurlu Fuji, su serpintisi, kasklar, saat kronometresi
local _ENV = F.env()
local red, wht, blue, org, blk = 'E02E26', 'F4F2EC', '3E6EB0', 'F8983A', '12141A'
theme {
    font = 'Liberation Sans', data = 'Liberation Sans Narrow', upper = true, radius = 3,
    text = wht, dim = '9CA2AE', label = 'FF9A80', accent = 'FFD98A', warn = 'FFAA3E', crit = 'FF4E42',
    bars = { red, 'E9E4D8', org, '868C98', 'F6CE4A' }, net = { 'E9E4D8', red },
    names = { system = 'Season of 1976', net = 'Pit Board', io = 'Slicks or Wets', proc = 'Qualifying Times', weather = 'Mount Fuji, Heavy Rain' },
    core = function(i) return 'P' .. i end, title_h = 27,
    title = function(y, name, note, i) rrect(PAD, y + 2, 24, 18, 2, i % 2 == 1 and red or wht) text(({ '1', '11', '2', '12', '3' })[i] or '1', PAD + 12, y + 16.4, 14, i % 2 == 1 and wht or red, 'c', true) at(PAD + 32, y + 16.4, 0, 1, 1, function() text(name, 0, 0, 15, wht, 'l', true, nil, true) end) if note then text(note, W - PAD, y + 15.4, 11, '9CA2AE', 'r', false, 'Liberation Sans Narrow') end grad(PAD, y + 22.4, F.INNER, 2.2, { { 0, i % 2 == 1 and red or wht }, { 1, i % 2 == 1 and red or wht, 0 } }, true) end,
    -- devir ışıkları
    bar = F.cells(8, function(x, y, h, c, a) poly({ x + 2, y + 0.8, x + 7, y + 0.8, x + 5, y + h - 0.8, x, y + h - 0.8 }, c, a) if a == 1 then poly({ x + 2, y + 0.8, x + 7, y + 0.8, x + 6.2, y + 3.4, x + 1.2, y + 3.4 }, 'FFFFFF', 0.4) end end, '343945'),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '3E4856' }, { 1, 'A9B4BE' } }) poly({ 210, 112, 292, 34, 312, 34, 400, 112 }, '6E7C8C') poly({ 266, 58, 292, 34, 312, 34, 340, 58, 326, 54, 314, 64, 302, 54, 290, 65, 278, 55 }, 'E3E9EE') for i = 0, 7 do F.cloud(170 + i * 38, 18 + i % 2 * 12, 1.4, '2E3642', 0.55) end F.hills(1281, 104, 6, 204, '3E4C48', 1, 46) rect(0, 116, W, 88, '4A505A') poly({ 0, 116, 420, 116, 420, 121, 0, 126 }, wht) for i = 9, 22 do if i % 2 == 0 then poly({ i * 19, 116, i * 19 + 19, 116, i * 19 + 19, 121, i * 19, 124 }, red) end end local t = second() for i = 0, 10 do rect((i * 57 - t * 8) % 480 - 40, 136 + i * 6, 50, 1.6, 'C9D3DC', 0.5) end
        for i, q in ipairs({ { 350, 152, 0.95, wht, '11', red }, { 292, 192, 1.45, red, '1', wht } }) do local x = q[1] + math.sin(t / 3 + i * 2.4) * 7 for k = 0, 9 do dot(x - (46 + k * 10) * q[3], q[2] - (5 + k * 2.4 + k % 3 * 4) * q[3], (5 + k * 1.3) * q[3], 'E3EAF0', 0.42 - k * 0.03) end F.car(x, q[2], q[3], q[4], 'race', { dark = blk }) at(x, q[2], 0, q[3], q[3], function() dot(-24, -11, 6, q[6]) text(q[5], -24, -8, 8, q[4] == red and red or wht, 'c', true) end) end
        F.rain(110, 'FFFFFF', 0.5, 0, 204, 0.3) F.veil('4A5462', 186, 204, 0.75) F.stamp(PAD - 2, 72, { size = 56, c = 'FFFFFF', c2 = 'FF8A74', c3 = 'E9EDF2', upper = true, sub = 'Liberation Sans Narrow' }) for i, q in ipairs({ { 42, blk, wht }, { 88, red, 'F6CE4A' } }) do at(q[1], 176, 0, 1, 1, function() F.blob({ -18, 12, -20, -4, -10, -19, 6, -19, 17, -8, 18, 10, 8, 15 }, q[2]) F.blob({ 2, -8, 18, -8, 18, 3, 3, 3 }, '9AC0D8') F.flow({ -17, -8, -4, -14, 10, -16 }, q[3], 3) rect(-18, 7, 34, 2.6, q[3]) end) end text(string.format('1:%02d.%02d', 14 + t % 5, (t * 37) % 100), 114, 183, 17, 'F6CE4A', 'l', true, 'Liberation Sans Narrow')
    end, paper = F.fade('242832', '0E1015'),
}
