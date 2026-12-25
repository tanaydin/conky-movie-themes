-- Sunset Boulevard (1950): havuz ışığı, malikâne, projektörler, zambak; gümüş ve altın
local _ENV = F.env()
local silver, gold, pool = hex('E8E6E0'), hex('D8B878'), hex('7FB8C4')
theme {
    font = 'Noto Serif Display', data = 'Lato',
    text = silver, dim = hex('A09C98'), label = gold, accent = hex('F2D79A'), warn = hex('E8A85A'), crit = hex('F27A68'),
    bars = { gold, pool, silver, hex('A8A0A8'), hex('E08A62') }, net = { pool, gold },
    names = { system = 'Ready for the Close-Up', net = 'Calls from the Studio', io = 'Silent Pictures', proc = 'The Waxworks', weather = '10086 Sunset' },
    title_h = 28, title = function(y, name, note) text(name, PAD, y + 17, 17.5, gold, 'l', true) if note then text(note, W - PAD, y + 17, 10.5, hex('A09C98'), 'r', false, 'Lato') end for i = 0, 2 do rect(PAD + i * 12, y + 22 + i * 1.8, W - 2 * PAD - i * 24, 0.7, gold, 1 - i * 0.28) end end, note_y = 17, graph = area_graph,
    -- art deco basamaklar
    bar = F.cells(16, function(x, y, h, c, a) for i = 0, 3 do rect(x + i * 3.4, y + h - 3 - i * 2.6, 2.6, 3 + i * 2.6, c, a) end end, hex('3A3638')),
    clip = true, header_h = 198,
    header = function()
        grad(0, 0, W, 198, { { 0, hex('25222C') }, { 1, hex('8E7E7A') } }) for i, a in ipairs({ -2.0, -1.5, -1.0 }) do at(230 + i * 44, 126, a + math.sin(second() / 9 + i) * 0.16, 1, 1, function() poly({ 0, 0, 240, -22, 240, 22 }, hex('FFF6DC'), 0.13) end) end
        local c = hex('1C1A20') rect(204, 74, 190, 58, c) poly({ 196, 76, 220, 58, 380, 58, 402, 76 }, c) rect(238, 42, 34, 34, c) poly({ 232, 44, 255, 26, 278, 44 }, c) rect(348, 48, 28, 28, c) poly({ 343, 50, 362, 34, 381, 50 }, c) for i = 0, 6 do rect(214 + i * 26, 96, 11, 24, i == 3 and hex('FFE9B4') or hex('6A5A44')) dot(219.5 + i * 26, 96, 5.5, i == 3 and hex('FFE9B4') or hex('6A5A44')) end rect(250, 52, 9, 13, hex('FFE9B4'))
        for i, x in ipairs({ 186, 406 }) do line({ x, 134, x + 3, 48 }, c, 3.4) for k = 0, 6 do local a = -math.pi * k / 6 F.flow({ x + 3, 48, x + 3 + math.cos(a) * 12, 42 + math.sin(a) * 9, x + 3 + math.cos(a) * 21, 53 + math.sin(a) * 8 }, c, 2.4) end end
        rect(0, 132, W, 66, hex('26242A')) poly({ 196, 142, 380, 142, 412, 190, 160, 190 }, silver) poly({ 200, 145, 376, 145, 405, 187, 168, 187 }, hex('2F7482')) within({ 200, 145, 376, 145, 405, 187, 168, 187 }, function() glow(290, 166, 110, hex('B9F0F2'), 0.7) for i = 0, 11 do local x, y = 176 + (i * 47) % 200, 150 + i * 3.2 F.flow({ x, y, x + 12, y - 3, x + 24, y, x + 36, y - 3 }, hex('E9FFFF'), 1, 0.6) end end)
        F.stamp(PAD - 2, 76, { size = 60, c = silver, c2 = gold, c3 = hex('CFCAC4'), sub = 'Noto Serif Display' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('201E24') }, { 1, hex('0F0E12') } }) for i = 0, 8 do ring(W, h, 60 + i * 26, gold, 0.8, 0.10, math.pi, 1.5 * math.pi) end end,
}
