-- Amadeus (1984): şamdanlar, klavsen, el yazması nota, peruk pembesi ve altın
local _ENV = F.env()
local gold, wine, cream, rose = hex('E9C36A'), hex('4A1424'), hex('FBEFD8'), hex('E8A0B0')
local function clef(x, y, s, c) F.flow({ x + 1 * s, y + 12 * s, x - 3 * s, y + 13 * s, x - 1 * s, y + 16 * s, x + 2.4 * s, y + 13 * s, x - 0.6 * s, y - 12 * s, x + 3 * s, y - 17 * s, x + 3 * s, y - 9 * s, x - 6 * s, y + 1 * s, x, y + 7.5 * s, x + 6 * s, y + 3 * s, x + 1 * s, y - 1.4 * s, x - 2.6 * s, y + 3 * s }, c, 1.5 * s) end
theme {
    font = 'Z003', data = 'P052', radius = 6,
    text = cream, dim = hex('C79AA0'), label = gold, accent = hex('FFDD8E'), warn = hex('FFB45A'), crit = hex('FF8472'),
    bars = { gold, rose, hex('A9C4D0'), hex('B8A0C0'), hex('F08A5A') }, net = { rose, gold },
    names = { system = 'Köchel Catalogue', net = 'The Emperor’s Court', io = 'Requiem in D minor', proc = 'Too Many Notes', weather = 'Vienna' },
    title_h = 29, title = function(y, name, note) for i = 0, 4 do rect(PAD - 4, y + 5 + i * 4, W - 2 * PAD + 8, 0.6, gold, 0.5) end clef(PAD + 5, y + 12.5, 0.82, gold) text(name, PAD + 20, y + 18, 21, cream) if note then text(note, W - PAD, y + 17, 11, hex('C79AA0'), 'r', false, 'P052') end end, note_y = 17,
    -- sekizlikler: kirişle bağlı notalar
    bar = F.cells(9, function(x, y, h, c, a, i) local d = ({ 0, 1.4, 2.6, 1.2 })[i % 4 + 1] oval(x + 3, y + h - 2 - d, 2.7, 2, c, a, -0.35) rect(x + 5, y + 1, 1, h - 3 - d, c, a) if i % 4 ~= 3 then rect(x + 5, y, 10, 1.9, c, a) end end, hex('7A3A4A')),
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, hex('2A0A16') }, { 1, hex('7A2438') } }) glow(300, 70, 170, hex('FFC25A'), 0.45) for i = 0, 4 do F.blob({ 170 + i * 62, -30, 196 + i * 62, 22 + i % 2 * 6, 232 + i * 62, -30 }, hex('8E2A40')) line({ 201 + i * 62, 20, 201 + i * 62, 30 }, gold, 2) end
        at(292, 178, 0, 1, 1, function() poly({ -92, -34, 84, -34, 108, -48, -66, -48 }, hex('F0DDB0')) rect(-92, -34, 176, 20, hex('C89A4A')) F.frame(-86, -31, 164, 14, 2, hex('F6E3B4'), 1) poly({ -60, -48, 106, -48, 128, -112, 10, -104, -30, -74 }, hex('A8344A')) F.flow({ -60, -48, -30, -74, 10, -104, 128, -112 }, gold, 2.4) for _, x in ipairs({ -84, 72 }) do F.flow({ x, -14, x + 5, 0, x + 2, 22 }, gold, 4) end for i = 0, 25 do rect(-84 + i * 6.2, -39, 5.4, 4.6, hex('2A1A14')) if i % 7 ~= 2 and i % 7 ~= 6 then rect(-80 + i * 6.2, -41, 3, 3, cream) end end end)
        for _, q in ipairs({ { 226, 128 }, { 392, 126 } }) do local x, y = q[1], q[2] line({ x, y, x, y - 34 }, gold, 2.4) curve(x - 15, y - 34, x - 13, y - 18, x + 13, y - 18, x + 15, y - 34, gold, 2) for k = -1, 1 do local f = math.sin(second() * 2 + k + x) rect(x + k * 15 - 2, y - 50 + (k == 0 and -4 or 0), 4, 17, cream) glow(x + k * 15, y - 56, 17, hex('FFD27A'), 0.85) F.blob({ x + k * 15 - 2.4, y - 53, x + k * 15 + f, y - 62, x + k * 15 + 2.4, y - 53 }, hex('FFE9A8')) end end
        at(312, 110, -0.08, 1, 1, function() rect(-26, -20, 52, 38, cream) for r_ = 0, 2 do for k = 0, 3 do rect(-22, -14 + r_ * 11 + k * 2, 44, 0.5, hex('6A4A3A')) end for k = 0, 6 do dot(-19 + k * 6.4, -13 + r_ * 11 + (k * 5 + r_ * 3) % 7, 1.4, hex('2A1A14')) end end end)
        F.stamp(PAD - 2, 72, { size = 58, c = cream, c2 = gold, c3 = hex('F0D5D0'), face = 'P052', sub = 'Z003', day = 23 })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, wine }, { 1, hex('240A14') } }) for y = 0, h, 48 do for x = 0, W, 48 do local X, Y = x + y % 96 / 2, y F.star(X, Y, 9, gold, 0.045, 4, 0.4) ring(X, Y, 14, gold, 0.8, 0.05) end end end,
}
