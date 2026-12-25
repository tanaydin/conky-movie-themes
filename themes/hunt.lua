-- The Hunt (2012): kasım ormanı, geyik, kilise penceresi, avcı turuncusu
local _ENV = F.env()
local orange, bark, frost, pine = hex('E87A30'), hex('2A211B'), hex('E3E8E6'), hex('4E6456')
theme {
    font = 'Lato', data = 'Lato', radius = 5,
    text = hex('F0ECE2'), dim = hex('A59C8E'), label = hex('E8B07A'), accent = hex('FFA45E'), warn = hex('F2B24A'), crit = hex('FF6C52'),
    bars = { orange, hex('8FA898'), hex('C9B08A'), hex('94908C'), hex('E05A3A') }, net = { hex('8FA898'), orange },
    names = { system = 'The Lodge', net = 'Word Gets Around', io = 'Kindergarten', proc = 'The Hunting Party', weather = 'November, Denmark' },
    title_h = 26, title = function(y, name, note) line({ PAD + 7, y + 18, PAD + 7, y + 11, PAD + 2, y + 6, PAD + 1, y + 2 }, orange, 1.6) line({ PAD + 7, y + 11, PAD + 12, y + 6, PAD + 13, y + 2 }, orange, 1.6) line({ PAD + 3, y + 7, PAD - 1, y + 6 }, orange, 1.4) line({ PAD + 11, y + 7, PAD + 15, y + 6 }, orange, 1.4) text(name, PAD + 23, y + 16, 15.5, hex('F0ECE2'), 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, hex('A59C8E'), 'r') end rect(PAD, y + 21.5, W - 2 * PAD, 0.8, hex('E8B07A'), 0.6) end,
    -- karda ayak izleri
    bar = F.cells(12, function(x, y, h, c, a, i) local o = i % 2 * 4.6 for s = 0, 1 do oval(x + 4 + s * 3.4, y + 3 + o - (s == 0 and 0.5 or -0.5) * 2.2, 3.2, 1.4, c, a, s == 0 and 0.14 or -0.14) end end, hex('4E4438')),
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, hex('A8B4B4') }, { 0.7, hex('E9DCC4') }, { 1, hex('B8A488') } }) glow(300, 104, 130, hex('FFF2D0'), 0.8)
        for l = 0, 2 do local r = random(120 + l) for i = 0, 12 - l * 2 do local x = r(-10, 430) if l < 2 or x < 196 and x > 176 or x > 380 then local c, w_ = ({ hex('BFB6A4'), hex('8A7C6A'), bark })[l + 1], 3 + l * 5 poly({ x, 0, x + w_, 0, x + w_ * 1.2, 186, x - w_ * 0.2, 186 }, c) for k = 0, 3 do local y = r(6, 90) line({ x + w_ / 2, y + 18, x + r(-34, 34), y - 6 }, c, 1 + l) end end end end
        rect(0, 176, W, 24, hex('8E6A48')) local r = random(125) for i = 1, 120 do oval(r(0, W), r(174, 200), r(2, 5), r(1, 2.2), ({ orange, hex('B8743A'), hex('6A4A30'), hex('D9A45A') })[i % 4 + 1], 0.9, r(0, 3)) end
        at(290, 182, 0, 1.12, 1.12, function() local c = hex('3A2A20') F.blob({ -36, -40, -30, -52, 4, -54, 18, -62, 26, -52, 20, -36, -8, -32, -32, -32 }, c) F.blob({ 12, -58, 22, -86, 32, -90, 46, -80, 44, -75, 32, -74, 28, -48 }, c) poly({ 22, -86, 13, -92, 25, -91 }, c) for _, x in ipairs({ -31, -23, 12, 19 }) do line({ x, -38, x + (x < 0 and -3 or 1), -18, x, 0 }, c, 3.2) end dot(-37, -44, 3.4, frost) dot(34, -83, 1.1, frost)      -- geyik
            for s = -1, 1, 2 do F.flow({ 27, -89, 27 + s * 12, -102, 27 + s * 15, -118, 27 + s * 9, -132 }, c, 2.4) for k = 0, 2 do line({ 27 + s * (12 + (k == 1 and 2 or 0)), -101 - k * 10, 27 + s * (22 + k), -110 - k * 11 }, c, 2) end end end)
        grad(0, 0, 200, 176, { { 0, hex('CFCBBC'), 0.9 }, { 0.7, hex('CFCBBC'), 0.75 }, { 1, hex('CFCBBC'), 0 } }, true) if second() % 12 == 0 then glow(196, 100, 40, hex('FFFFFF'), 0.9) end F.man(392, 190, 1.3, hex('23201C'), { coat = true, hat = true }) rect(385, 160, 14, 9, orange) line({ 398, 170, 378, 138 }, hex('23201C'), 2.4)
        F.stamp(PAD - 2, 74, { size = 58, c = hex('2A211B'), c2 = hex('A8440E'), c3 = hex('2A211B') })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('3A2E25') }, { 1, hex('191410') } }) for i = 0, 6 do rect(24 + i * 64, 200, 5, h, hex('000000'), 0.13) end end,
}
