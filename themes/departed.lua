-- The Departed (2006): Boston silüeti, altın kubbe, zarf, köşelerdeki çarpılar
local _ENV = F.env()
local green, gold, red = hex('5E9A78'), hex('E3BC5A'), hex('D8443A')
theme {
    font = 'Nimbus Sans Narrow', data = 'Lato', radius = 3,
    text = hex('E8ECEA'), dim = hex('93A39C'), label = gold, accent = gold, warn = hex('F0A04A'), crit = hex('FF6B5C'),
    bars = { green, gold, hex('7FA3B8'), hex('A89A86'), red }, net = { green, red },
    names = { system = 'Special Investigations', net = 'Burner Phone', io = 'Sealed Files', proc = 'Informants', weather = 'Over the Charles' },
    core = function(i) return 'Unit ' .. i end, title_h = 25,
    title = function(y, name, note, i) text(name, PAD, y + 16, 17, hex('F4F6F4'), 'l', true) if note then text(note, W - PAD, y + 15, 10.5, hex('93A39C'), 'r', false, 'Lato') end rect(PAD, y + 21, W - 2 * PAD, 1.4, green) end,
    mark = function(i, x, y, c) line({ x, y - 8, x + 8, y }, red, 1.8, i % 3 == 1 and 1 or 0.35) line({ x + 8, y - 8, x, y }, red, 1.8, i % 3 == 1 and 1 or 0.35) return 17 end,
    -- mesaj baloncukları
    bar = F.cells(15, function(x, y, h, c, a, i) rrect(x, y, 13, h - 2.5, 3, c, a) poly({ x + (i % 2 == 0 and 2 or 7), y + h - 3, x + (i % 2 == 0 and 6 or 11), y + h - 3, x + (i % 2 == 0 and 2 or 11), y + h }, c, a) end, hex('2A3A35')),
    clip = true, header_h = 188,
    header = function()
        grad(0, 0, W, 188, { { 0, hex('24414A') }, { 1, hex('C08A56') } })
        F.city(13, 150, 34, 96, hex('1D2B2F'), hex('F2D08A'), 22, 40)
        grad(0, 0, 250, 150, { { 0, hex('14252B'), 0.92 }, { 0.6, hex('14252B'), 0.85 }, { 1, hex('14252B'), 0 } }, true)
        rect(272, 98, 76, 54, hex('8E4A3A')) for i = 0, 5 do rect(278 + i * 12, 108, 3, 36, hex('EDE6D6')) end rect(268, 96, 84, 5, hex('EDE6D6')) F.wedge(310, 96, 26, math.pi, 2 * math.pi, gold) for i = -2, 2 do F.flow({ 310, 71, 310 + i * 8, 80, 310 + i * 10, 95 }, hex('A8832E'), 0.9) end rect(306, 60, 8, 11, hex('EDE6D6')) poly({ 306, 61, 310, 50, 314, 61 }, gold)
        rect(0, 150, W, 38, hex('22363A')) for i = 0, 22 do rect(i * 19, 156 + i % 4 * 7, 13, 1.2, gold, 0.4) end
        at(368, 164, -0.12, 1, 1, function() rect(-38, -20, 76, 42, hex('E3D2A6')) line({ -38, -20, 0, 6, 38, -20 }, hex('A8926A'), 1.4) text('CITIZENS', 0, 16, 11, red, 'c', true) end)
        text(clock(), PAD - 2, 76, 72, hex('F6F3EA'), 'l', true) text(date('%A'), PAD, 102, 22, gold, 'l', true) text(date('%d %B %Y'), PAD, 120, 14, hex('F6F3EA'), 'l', true) text(up() .. ' undercover', PAD, 170, 12, hex('E8ECEA'), 'l', false, 'Lato')
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('1C2927') }, { 1, hex('101816') } }) for y = 200, h, 44 do line({ W - 60, y, W + 10, y + 70 }, red, 0.8, 0.05) line({ W + 10, y, W - 60, y + 70 }, red, 0.8, 0.05) end end,
}
