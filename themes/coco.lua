-- Coco (2017): kadife çiçeği köprüsü, fener ışıkları, kesme kâğıt flamalar, beyaz gitar
local _ENV = F.env()
local mari, night, pink, teal, cream = hex('FF9A1F'), hex('24104A'), hex('F0498E'), hex('35C8C0'), hex('FFF1D6')
local function flower(x, y, r, a) for k = 0, 2 do F.star(x, y, r * (1 - k * 0.3), k % 2 == 0 and mari or hex('FFC24A'), a, 9, 0.72, k * 0.3) end end
theme {
    font = 'URW Bookman', data = 'Lato', radius = 10,
    text = cream, dim = hex('C0A2DC'), label = hex('FFC24A'), accent = mari, warn = hex('FFB03A'), crit = hex('FF6F6A'),
    bars = { mari, teal, pink, hex('A07AF0'), hex('FF6A4A') }, net = { teal, pink },
    names = { system = 'Land of the Dead', net = 'Marigold Bridge', io = 'The Ofrenda', proc = 'La Familia', weather = 'Santa Cecilia' },
    title_h = 27, title = function(y, name, note, i) flower(PAD + 7, y + 10.5, 9, 1) text(name, PAD + 23, y + 16, 15, hex('FFC24A'), 'l', true) if note then text(note, W - PAD, y + 16, 10.5, hex('C0A2DC'), 'r', false, 'Lato') end for k = 0, 23 do local x = PAD + k * 15.8 poly({ x, y + 21, x + 14.5, y + 21, x + 11, y + 26, x + 7.2, y + 23.6, x + 3.4, y + 26 }, ({ pink, teal, mari, hex('A07AF0') })[k % 4 + 1], 0.75) end end,
    -- taç yaprakları
    bar = F.cells(11, function(x, y, h, c, a, i) if a == 1 then F.star(x + 5, y + 5.5, 5.4, c, 1, 8, 0.7, i * 0.4) dot(x + 5, y + 5.5, 1.8, hex('FFE9A8')) else F.star(x + 5, y + 5.5, a == 0.4 and 4.6 or 3, c, a, 8, 0.7) end end, hex('5A3A8A'), 0.9),
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, hex('160A38') }, { 0.6, hex('5A2A8A') }, { 1, hex('C04A8E') } }) F.stars(33, 50, 0, 0, W, 110, cream)
        local r = random(10) for i = 0, 9 do local x, n = 190 + i * 25, math.floor(r(3, 8)) for k = 0, n do local w_ = 24 - k * 1.6 rect(x + k * 0.8, 160 - k * 13, w_, 13, ({ hex('3A1A6A'), hex('4E2480'), hex('2E1458') })[k % 3 + 1]) for m = 0, 2 do dot(x + 5 + m * 7, 154 - k * 13, 1.5, ({ hex('FFD36A'), teal, pink, mari })[math.floor(r(1, 4.99))], 0.95) end end end
        for i = 0, 8 do local x = i * 50 + 4 curve(i * 50 - 6, 0, x + 6, 9, x + 30, 9, x + 44, 0, cream, 0.8, 0.7) if i > 3 then rect(x + 5, 6, 27, 17, ({ pink, teal, mari })[i % 3 + 1]) for k = 0, 2 do dot(x + 10 + k * 8, 13, 2.2, night) end for k = 0, 3 do F.wedge(x + 8.4 + k * 6.8, 23, 3.4, 0, math.pi, ({ pink, teal, mari })[i % 3 + 1]) end end end
        F.blob({ -20, 220, 60, 180, 160, 156, 270, 152, 440, 172, 440, 190, 280, 170, 170, 180, 90, 200, 40, 230 }, hex('E07A10')) glow(240, 160, 130, mari, 0.5) for i = 1, 130 do local t = r() local x = t * 440 - 10 local y = 196 - math.sin(math.min(1, t * 1.25) * 1.6) * 38 + math.max(0, t - 0.6) * 38 flower(x, y + r(-7, 9), r(2, 4.6), 1) end
        F.man(268, 160, 1.05, hex('1A0A30')) at(276, 140, 0.9, 1, 1, function() oval(0, 0, 9, 7, cream) oval(-9, 0, 6.6, 5.4, cream) dot(-3, 0, 2.4, hex('1A0A30')) rect(5, -1.4, 22, 2.8, cream) rect(26, -2.6, 6, 5.2, hex('FFD36A')) end) at(236, 162, 0, 0.7, 0.7, function() F.blob({ -16, -4, -14, -12, 8, -14, 14, -6, 10, -2, -10, -2 }, teal) line({ -10, -4, -12, 4 }, teal, 3) line({ 8, -4, 10, 4 }, teal, 3) dot(18, -15, 5, teal) F.flow({ -15, -8, -24, -16, -20, -24 }, pink, 2.4) end)
        local t = second() for i = 1, 24 do local x, y = (r(0, W) + t * r(1, 4)) % W, (r(0, 190) + t * r(1, 5)) % 190 oval(x, y, 2.6, 1.4, mari, 0.8, i + t * 0.3) end
        F.stamp(PAD - 2, 76, { size = 56, c = cream, c2 = hex('FFC24A'), c3 = hex('F2DCF0'), sub = 'URW Bookman' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('2E1458') }, { 1, hex('160A30') } }) for i = 0, 4 do glow(i * 100, h, 90, mari, 0.16) end end,
}
