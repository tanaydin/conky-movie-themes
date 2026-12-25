-- Monty Python and the Holy Grail (1975): hindistancevizi, kara şövalye, tavşan, dev ayak, el yazması çerçevesi
local _ENV = F.env()
local red, blue, gold, ink = 'B8322A', '2E5E9A', 'D8A02E', '33261A'
theme {
    font = 'P052', data = 'Lato', radius = 3,
    text = '3A2A1C', dim = '8A7252', label = 'A82E22', accent = 'B0341E', warn = 'A05E00', crit = 'B8200E',
    bars = { red, blue, gold, '8A7E6A', '4E8A4A' }, net = { blue, red },
    names = { system = 'Camelot (Only a Model)', net = 'The Holy Hand Grenade', io = 'A Shrubbery', proc = 'Knights Who Say Ni', weather = 'Swallow Airspeed' }, title_h = 28,
    title = function(y, name, note, i) local c = ({ red, blue, '4E8A4A' })[i % 3 + 1] rect(PAD - 2, y, 24, 24, c) F.frame(PAD - 2, y, 24, 24, 0, gold, 2) text(name:sub(1, 1), PAD + 10, y + 18.4, 20, 'FBEFD0', 'c', true) text(name:sub(2), PAD + 27, y + 17, 17, '3A2A1C', 'l', true) if note then text(note, W - PAD, y + 16, 10.5, '8A7252', 'r', false, 'Lato') end F.flow({ PAD + 28, y + 23, PAD + 120, y + 21.4, PAD + 230, y + 24, W - PAD, y + 22 }, gold, 1.4) end,
    -- mazgallı sur
    bar = F.cells(8, function(x, y, h, c, a, i) rect(x, y + 3.4, 8.3, h - 3.4, c, a) rect(x + 1.4, y, 4.6, 3.6, c, a) if a == 1 and i % 2 == 0 then rect(x + 3.2, y + 5.4, 1.4, 3.6, 'FBEFD0') end end, 'DCC9A0', 0.99),
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, 'F6E6BE') rect(176, 12, 232, 180, '8EC4DC') for i = 0, 3 do F.cloud(202 + i * 60, 36 + i % 2 * 14, 0.7, 'FFFFFF', 0.95) end F.hills(691, 134, 9, 192, '8EB85A', 1, 50, true) rect(0, 192, W, 12, 'F6E6BE') rect(408, 0, 12, 204, 'F6E6BE')
        for _, q in ipairs({ { 330, 46, 60 }, { 350, 66, 40 }, { 382, 50, 60 } }) do local x, h_ = q[1], q[3] rect(x, 142 - h_, 18, h_, 'E3DAC2') poly({ x - 3, 142 - h_, x + 9, 118 - h_, x + 21, 142 - h_ }, red) line({ x + 9, 118 - h_, x + 9, 106 - h_ }, ink, 1) poly({ x + 9, 106 - h_, x + 19, 109 - h_, x + 9, 112 - h_ }, gold) end rect(344, 112, 44, 30, 'E3DAC2') rrect(358, 122, 14, 20, 7, ink)
        at(286, 182, 0, 1.45, 1.45, function() local c = '1E1C1E' line({ -4, -20, -7, 0 }, c, 6) line({ 5, -20, 8, 0 }, c, 6) F.blob({ -11, -18, -12, -38, 0, -43, 12, -38, 11, -18 }, c) rrect(-7, -57, 14, 17, 4, c) rect(-5, -51, 10, 2, 'F6E6BE') for i = -1, 1 do dot(i * 3, -46, 0.7, 'F6E6BE') end poly({ -1, -57, 2, -70, 9, -66, 3, -57 }, red) dot(-13, -34, 3, red) dot(13, -34, 3, red) local t = second() for i = 0, 2 do dot(-17 - (i + t) % 3 * 3, -33 + (i + t) % 3 * 5, 1.4, red) end at(-25, 0, 1.3, 1, 1, function() rrect(-3, -10, 6, 19, 3, c) line({ 0, -10, 0, -32 }, 'B9C0C6', 2.4) line({ -5, -11, 5, -11 }, gold, 2) end) end)
        at(218, 184, 0, 1.1, 1.1, function() F.blob({ -10, 0, -12, -9, -3, -14, 8, -9, 9, 0 }, 'FFFFFF') dot(8, -14, 5.6, 'FFFFFF') oval(6, -23, 2, 6.4, 'FFFFFF', 1, -0.1) oval(11, -23, 2, 6.4, 'FFFFFF', 1, 0.2) dot(10, -15, 1.1, red) poly({ 11, -10, 14, -10, 12.5, -7 }, red) end) local d = second() % 12 < 2 and 0 or -62 at(222, 14 + d, 0, 1, 1, function() F.blob({ -13, -20, -13, 30, -20, 46, -12, 54, 26, 54, 32, 46, 14, 36, 13, -20 }, 'F2B48E') for i = 0, 3 do oval(14 + i * 6, 52 - i, 3.4, 4, 'F8C8A6') end end)
        F.frame(176, 12, 232, 180, 0, gold, 4) F.frame(172, 8, 240, 188, 0, red, 1.6) F.stamp(PAD - 2, 72, { size = 58, c = ink, c2 = red, c3 = ink }) for i = 0, 1 do local x, k = 50 + i * 42, second() % 2 * 3 at(x + (i == 0 and k or -k), 170, i == 0 and 1.57 or -1.57, 1, 1, function() F.wedge(0, 0, 18, 0, math.pi, '6A4424') oval(0, 0, 18, 6, 'FBF6EA') oval(0, 0, 12, 3.4, 'D9D2C0') end) end
    end, paper = F.fade('F8EBCB', 'EBD6A6'),
}
