-- Come and See (1985): sisli bataklık, leylek, geriye akan saat; kül ve soluk yeşil
local _ENV = F.env()
local ash, moss, ember, dark = hex('D3D6CC'), hex('8A9A7C'), hex('C8704A'), hex('23261F')
theme {
    font = 'Bitstream Charter', data = 'Liberation Sans', radius = 3,
    text = hex('E4E6DC'), dim = hex('98A08E'), label = hex('BCC8A8'), accent = hex('EBC79A'), warn = hex('DDA052'), crit = hex('E8745A'),
    bars = { hex('A9B89A'), hex('C9BFA0'), hex('8EA4A6'), hex('8A8578'), ember }, net = { hex('8EA4A6'), ember },
    names = { system = 'The Village', net = 'Ringing Ears', io = 'The Peat Bog', proc = 'Those Who Remain', weather = 'Belarus, 1943' },
    title_h = 27, title = function(y, name, note) text(name, PAD, y + 16, 16.5, ash, 'l', false, nil, true) if note then text(note, W - PAD, y + 16, 10.5, hex('98A08E'), 'r', false, 'Liberation Sans') end grad(PAD, y + 21.5, W - 2 * PAD, 1.2, { { 0, moss }, { 0.7, moss, 0.5 }, { 1, moss, 0 } }, true) end, graph = area_graph,
    -- sazlar
    bar = F.cells(4, function(x, y, h, c, a, i) local k = 5 + i * 7 % 6 line({ x + 1.4, y + h, x + 1.4 + (i * 3 % 5 - 2) * 0.5, y + h - k }, c, 1.7, a) end, hex('484D40')),
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, hex('8E9688') }, { 1, hex('CFD2C2') } }) for l = 0, 2 do local r = random(90 + l) for i = 0, 15 do local x = r(-10, 430) if l < 2 or x > 330 then local c = ({ hex('A6AE9C'), hex('7E8874'), hex('3A4034') })[l + 1] line({ x, 178, x + r(-5, 5), 30 + r(0, 50) }, c, 1.8 + l * 1.8) for k = 0, 3 do local y = 60 + k * 24 + r(0, 12) line({ x, y, x + r(-22, 22), y - r(8, 20) }, c, 0.9 + l * 0.6) end end end oval(210, 150 + l * 12, 260, 15, hex('E3E6DA'), 0.4) end
        rect(0, 166, W, 34, hex('5E6856')) for i = 0, 12 do oval(i * 38 + 8, 176 + i % 3 * 8, 26, 3, hex('AEB6A2'), 0.5) end      -- bataklık suyu
        at(286, 176, 0, 1.1, 1.1, function() local w_, d = hex('F6F6EE'), hex('2A2C28') line({ -2, -32, -3, 0 }, hex('B85A3E'), 1.6) line({ 5, -32, 4, -16, 8, -14 }, hex('B85A3E'), 1.6) F.blob({ -28, -34, -14, -46, 8, -48, 16, -40, 4, -30, -14, -30 }, w_) F.blob({ -36, -32, -20, -42, -4, -40, -14, -31 }, d) F.flow({ 10, -44, 19, -56, 15, -68, 18, -76 }, w_, 5) dot(19, -77, 4.6, w_) poly({ 21, -80, 47, -72, 21, -74 }, hex('B85A3E')) dot(20, -78, 0.9, d) oval(0, 4, 24, 3, d, 0.25) end)
        F.man(372, 184, 1.2, hex('2E332A'), { coat = true }) line({ 378, 162, 384, 128 }, hex('2E332A'), 1.8)
        local cx, cy = 218, 58 ring(cx, cy, 22, hex('4A5244'), 2) for i = 0, 11 do local a = i * math.pi / 6 line({ cx + math.cos(a) * 17, cy + math.sin(a) * 17, cx + math.cos(a) * 20, cy + math.sin(a) * 20 }, hex('4A5244'), 1.2) end local a = -second() / 60 * 2 * math.pi - math.pi / 2 line({ cx, cy, cx + math.cos(a) * 16, cy + math.sin(a) * 16 }, ember, 1.6) line({ cx, cy, cx - 8, cy - 7 }, hex('4A5244'), 2) dot(cx, cy, 2, hex('4A5244'))      -- saniye ibresi geriye döner
        grad(0, 0, 200, 176, { { 0, hex('B4BAAA'), 0.9 }, { 0.7, hex('B4BAAA'), 0.75 }, { 1, hex('B4BAAA'), 0 } }, true) F.stamp(PAD - 2, 72, { size = 58, c = dark, c2 = hex('8A3E22'), c3 = dark, sub = 'Bitstream Charter' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('363B31') }, { 1, hex('1A1D18') } }) end,
    overlay = function(h) local t, r = second(), random(95) for i = 1, 26 do local x, y = (r(0, W) + t * 0.8) % W, (r(0, h) + t * r(1, 3)) % h oval(x, y, 1.8, 0.9, ash, 0.25, i) end end,
}
