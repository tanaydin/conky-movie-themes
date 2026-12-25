-- Memories of Murder (2003): altın pirinç tarlası, yağmur, bostan korkuluğu, su kanalı, kırmızı elbise
local _ENV = F.env()
local gold, red, green, blk = 'E8BC4A', 'C8352A', '5E7A5A', '1E1C16'
theme {
    font = 'Noto Serif CJK KR', data = 'Lato', radius = 3,
    text = 'F0EAD6', dim = 'A6A084', label = 'E8CE82', accent = 'FFE59A', warn = 'E8A444', crit = 'EC6650',
    bars = { gold, '8EB094', red, '8E8A72', 'DC8A4A' }, net = { '8EB094', gold },
    names = { system = '살인의 추억  Memories', net = '라디오  Song Requests', io = '증거  Evidence', proc = '용의자  Suspects', weather = '비  Rainy Nights' }, title_h = 27, graph = area_graph,
    title = function(y, name, note) text(name, PAD, y + 15.5, 14, 'E8CE82', 'l', true) if note then text(note, W - PAD, y + 15, 10.5, 'A6A084', 'r', false, 'Lato') end local r = random(#name) for i = 0, 62 do local x = PAD + i * 6.1 line({ x, y + 25.4, x + r(-1.4, 1.8), y + 25.4 - r(2.4, 6) }, gold, 0.9, 0.75) end end,
    -- başaklar
    bar = F.cells(7, function(x, y, h, c, a, i) local o = i % 3 * 0.8 F.flow({ x + 1, y + h, x + 1.6, y + 5, x + 4, y + 1.4 + o }, c, 1, a) for k = 0, 2 do oval(x + 2.4 + k * 1, y + 5.4 - k * 1.7 + o, 1.9, 1.1, c, a, -0.8) end end, '4E4A36'),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '56666A' }, { 0.62, 'B9BCA0' }, { 1, 'E3CE86' } }) for i = 0, 5 do F.cloud(180 + i * 50, 16 + i % 2 * 16, 1.6, '48565A', 0.55) end F.hills(901, 104, 12, 204, '6E8278', 1, 50, true) rect(0, 118, W, 86, 'D0A23E') local t, r = second(), random(902)
        for i = 0, 6 do local x = 170 + i * 42 line({ x, 120, x, 90 }, blk, 1.4) line({ x - 6, 93, x + 6, 93 }, blk, 1.2) end poly({ 278, 118, 292, 118, 260, 204, 176, 204 }, '8E7A4E')
        at(372, 156, 0, 1, 1, function() line({ 0, 34, 0, -40 }, '4A3820', 3) line({ -28, -22, 28, -22 }, '4A3820', 3) F.blob({ -26, -26, 26, -26, 24, -14, 12, -14, 13, 14, -13, 14, -12, -14, -24, -14 }, 'B9B49C') dot(0, -40, 8, 'E9DDB8') poly({ -17, -42, 17, -42, 0, -56 }, 'A87E3A') end) at(262, 186, 0, 1.25, 1.25, function() F.man(0, 0, 1.1, '3A3E3A', { coat = true, arm = { 17, -34 } }) glow(17, -35, 24, 'FFF6C8', 0.9) poly({ 17, -35, 74, -58, 74, -18 }, 'FFF6C8', 0.25) end) F.man(320, 142, 0.6, red, { dress = true }) line({ 323, 124, 323, 113 }, blk, 1) F.wedge(323, 116, 9, math.pi, 2 * math.pi, red)
        for j = 0, 3 do for i = 0, 52 do local x, y = i * 8.4 + r(-3, 3), 146 + j * 20 if not (x > 262 - j * 26 and x < 290 - j * 8) or j == 3 then local s = math.sin(t / 2 + i * 0.4) * 2 F.flow({ x, y + 12, x + s * 0.4, y, x + s + 2, y - 10 }, j % 2 == 0 and 'F0C85A' or 'B98A2E', 1.8) end end end
        F.rain(55, 'F0F2E6', 0.4, 0, 200, 0.15) F.veil('87938C', 190, 118, 0.7) F.stamp(PAD - 2, 72, { size = 54, c = 'FFF8E4', c2 = 'FFE08A', c3 = blk, sub = 'Noto Serif CJK KR' })
    end, paper = F.fade('32301F', '15140D'),
}
