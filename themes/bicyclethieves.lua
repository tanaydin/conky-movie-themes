-- Bicycle Thieves (1948): Roma'da duvar, baba oğul, bisiklet yığını, afiş merdiveni
local _ENV = F.env()
local ink, lite = '1D1B18', 'E9E3D2'
local function bike(x, y, s, c, a) at(x, y, 0, s, s, function() for _, q in ipairs({ -15, 15 }) do ring(q, -10, 10, c, 1.7, a) for k = 0, 3 do local v = k * math.pi / 4 + second() * 0.02 line({ q + math.cos(v) * 10, -10 + math.sin(v) * 10, q - math.cos(v) * 10, -10 - math.sin(v) * 10 }, c, 0.4, a) end end line({ -15, -10, -7, -24, 9, -24, -1, -10, -15, -10 }, c, 1.8, a) line({ -1, -10, -8, -28 }, c, 1.8, a) line({ 15, -10, 8, -30, 14, -31 }, c, 1.8, a) line({ -13, -28.6, -4, -28.6 }, c, 2.6, a) dot(-1, -10, 2.4, c, a) end) end
theme {
    font = 'URW Bookman', data = 'Lato', radius = 2,
    text = lite, dim = 'A8A08C', label = 'D9CBA2', accent = 'F6DE9E', warn = 'DDA252', crit = 'E46F56',
    bars = { 'D9CBA2', 'A8B4B0', 'C89A64', '8A857A', 'D0704A' }, net = { 'A8B4B0', 'C89A64' },
    names = { system = 'Ladri di Biciclette', net = 'Word on the Street', io = 'Pawnshop Sheets', proc = 'Porta Portese', weather = 'Roma, 1948' }, title_h = 27,
    title = F.icon_title(function(x, y) bike(x + 1, y + 7.4, 0.52, 'F6DE9E') end, lite, { size = 16, dx = 28, rule = '6E685A' }),
    -- bisiklet zinciri
    bar = function(x, y, w, h, pct, c, ghost) for i = 0, w // 8 - 1 do local X, p = x + i * 8 + 1, (i + 0.5) / (w // 8) * 100 local on = p <= pct local col, a = (on or p <= ghost) and c or '4A463C', on and 1 or p <= ghost and 0.45 or 1 rrect(X, y + 3.6, 9, 4, 2, col, a * (i % 2 == 0 and 1 or 0.6)) dot(X + 1.5, y + 5.6, 1, '1A1814') end end,
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, 'B4AF9F' }, { 1, 'DED6C0' } }) for i, q in ipairs({ { 178, 74, 'A39B88' }, { 252, 86, '958D7A' }, { 338, 92, 'A89F8A' } }) do rect(q[1], 10 + i % 2 * 14, q[2], 170, q[3]) for a = 0, 1 do for b = 0, 2 do local x, y = q[1] + 12 + a * 36, 24 + i % 2 * 14 + b * 36 rect(x, y, 16, 24, '5A5446') rect(x - 5, y, 5, 24, '736B5A') rect(x + 16, y, 5, 24, '736B5A') rect(x - 6, y + 25, 28, 2, 'C9C0A8') end end end F.flow({ 252, 52, 296, 62, 338, 50 }, '3A362E', 0.9) for i = 0, 3 do rect(262 + i * 17, 57, 11, 13, i % 2 == 0 and 'F4EEDC' or 'C9C0A8') end
        rect(0, 172, W, 28, '8E8674') rect(0, 170, W, 3, '6A6352') for i = 0, 5 do bike(342 + i * 15, 178 - i % 2 * 4, 0.95, '3A362E', 0.5 + i % 2 * 0.3) end
        F.man(232, 192, 1.75, ink, { hat = true, coat = true }) at(276, 193, 0, 1, 1, function() F.man(0, 0, 1.15, '4A4438') rect(-8, -39, 16, 0, ink) end) line({ 247, 160, 266, 170 }, ink, 5) F.veil('C4BDAA', 196, 200, 0.92)
        F.stamp(PAD - 2, 72, { size = 58, c = ink, c2 = '8E4A20', c3 = '2A2722' }) for i = 0, 1 do line({ 40 + i * 20, 196, 48 + i * 12, 138 }, '6A5638', 2.6) end for i = 0, 5 do line({ 41 + i * 1.3, 190 - i * 9, 60 - i * 1.3, 190 - i * 9 }, '6A5638', 2) end bike(112, 194, 1.2, ink)
    end, paper = F.fade('35322A', '181713'),
}
