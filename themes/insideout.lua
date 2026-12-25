-- Inside Out (2015): beş duygu küresi, uzun bellek rafları, kumanda paneli, kişilik adaları
local _ENV = F.env()
local C = { 'F8D030', '4A8EF0', 'F04A3E', '9A5EE0', '6EC04A' }
local function orb(x, y, r, c) dot(x, y, r, c) dot(x, y, r * 0.66, 'FFFFFF', 0.28) dot(x - r * 0.35, y - r * 0.38, r * 0.24, 'FFFFFF', 0.9) end
theme {
    font = 'Quicksand', data = 'Ubuntu', radius = 16,
    text = 'F6F0FF', dim = 'AFA0D8', label = 'FFE06A', accent = 'FFE88A', warn = 'FFB04A', crit = 'FF7A70',
    bars = C, net = { C[2], C[1] },
    names = { system = 'Headquarters', net = 'Train of Thought', io = 'Long-Term Memory', proc = 'Core Memories', weather = 'San Francisco' },
    core = function(i) return ({ 'Joy', 'Sadness', 'Anger', 'Fear' })[i] or 'Core ' .. i end, title_h = 27,
    title = F.icon_title(function(x, y, i) glow(x, y, 13, C[(i - 1) % 5 + 1], 0.7) orb(x, y, 7, C[(i - 1) % 5 + 1]) end, 'F6F0FF', { size = 16, rule = '5E4AA0' }),
    bar = F.cells(10, function(x, y, h, c, a, i) if a == 1 then orb(x + 4.6, y + h / 2, 4.5, c) else dot(x + 4.6, y + h / 2, 4, c, a) end end, '4E3E8A', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '2A1E6A' }, { 1, 'B06AD0' } }) F.stars(741, 40, 0, 0, W, 120, 'FFFFFF') local r, t = random(742), second()
        for s = 0, 2 do local x0, y0 = 184 + s * 20, 16 + s * 6 end for j = 0, 5 do F.flow({ 170, 24 + j * 15, 240, 20 + j * 15, 330, 26 + j * 14, 430, 18 + j * 13 }, 'E3CCFF', 1.6, 0.5) for i = 0, 17 do local x = 174 + i * 14.4 orb(x, 17 + j * 15 + math.sin(i / 5) * -3, 5, C[(r() * 5 // 1) + 1]) end end
        F.blob({ 170, 214, 190, 164, 304, 148, 418, 164, 440, 214 }, 'E9DCF8') F.blob({ 196, 214, 212, 176, 304, 163, 396, 176, 412, 214 }, 'B8A0E0') for i = 0, 8 do local x = 222 + i * 20 dot(x, 184 + math.abs(i - 4) * 1.6, 5, C[(i + t) % 5 + 1]) end line({ 304, 184, 304, 172 }, '5E4AA0', 4) dot(304, 170, 5, 'F04A3E')
        local b = function(i) return math.abs(math.sin(t * 0.8 + i)) * 4 end at(224, 156 - b(1), 0, 1, 1, function() glow(0, -14, 40, C[1], 0.7) F.star(0, -14, 24, C[1], 1, 5, 0.6) F.blob({ -9, -28, -10, -42, 2, -46, 11, -38, 8, -28 }, '3E6EE0') dot(-5, -18, 2.6, '2A2050') dot(5, -18, 2.6, '2A2050') F.flow({ -6, -10, 0, -5, 6, -10 }, '2A2050', 2) end) at(270, 158, 0, 1, 1, function() F.blob({ -17, 0, -20, -20, -10, -36, 10, -36, 20, -20, 17, 0 }, C[2]) F.blob({ -18, -22, -14, -40, 6, -44, 19, -28, 12, -30, -4, -34 }, '2A5AB0') for _, x in ipairs({ -6, 7 }) do ring(x, -20, 6, 'FFFFFF', 1.6) dot(x, -19, 2.4, '16204A') end F.flow({ -4, -8, 0, -10, 5, -8 }, '16204A', 1.8) end)
        at(316, 157 - b(3) * 0.5, 0, 1, 1, function() rrect(-16, -32, 32, 32, 5, C[3]) for i = -1, 1 do F.flame(i * 8, -30, 0.55 + math.abs(math.sin(t + i)) * 0.3) end line({ -9, -23, -3, -19 }, '4A0E0A', 2.4) line({ 9, -23, 3, -19 }, '4A0E0A', 2.4) dot(-5, -16, 2.4, 'FFFFFF') dot(6, -16, 2.4, 'FFFFFF') rect(-7, -9, 15, 3, 'FFFFFF') end) at(358, 158 - b(4), 0, 1, 1, function() rrect(-6, -46, 13, 46, 6, C[4]) dot(-4, -36, 5, 'FFFFFF') dot(6, -36, 5, 'FFFFFF') dot(-4, -36, 1.7, '2A1450') dot(6, -36, 1.7, '2A1450') F.flow({ -3, -24, 0, -26, 3, -23, 6, -25 }, '2A1450', 1.6) F.flow({ 1, -46, 3, -55, 7, -57 }, C[4], 2) end) at(396, 158, 0, 1, 1, function() F.blob({ -13, 0, -9, -19, 9, -19, 14, 0 }, '3E9A4A') oval(0, -27, 12, 11, C[5]) F.blob({ -14, -24, -13, -40, 3, -44, 14, -34, 14, -24, 7, -34 }, '2E7A3E') line({ -7, -28, -2, -27 }, '1E3A1A', 2) line({ 3, -27, 8, -28 }, '1E3A1A', 2) line({ -3, -20, 5, -22 }, '1E3A1A', 1.6) end)
        F.veil('3A2A80', 186, 150, 0.8) F.stamp(PAD - 2, 72, { size = 58, c = 'FFFFFF', c2 = C[1], c3 = 'F0E6FF' }) for i = 1, 5 do glow(10 + i * 26, 174, 18, C[i], 0.7) orb(10 + i * 26, 174, 10, C[i]) end
    end, paper = F.fade('3A2A78', '1C1440'),
}
