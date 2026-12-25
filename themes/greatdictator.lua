-- The Great Dictator (1940): balon dünya, uzun masa, mikrofonlar; insanlığa çağrı
local _ENV = F.env()
local white, grey, dark, sky = hex('F0EDE4'), hex('A7A49C'), hex('191A1D'), hex('9CC4D8')
theme {
    font = 'C059', data = 'Liberation Sans',
    text = white, dim = grey, label = hex('D8D4C8'), accent = sky, warn = hex('E8B878'), crit = hex('F08072'),
    bars = { white, sky, hex('C2BEB2'), hex('8E8B84'), hex('E0A088') }, net = { sky, white },
    names = { system = 'Tomainia', net = 'The Radio Address', io = 'The Barber’s Shop', proc = 'You Are Not Machines', weather = 'Osterlich Skies' },
    title_h = 27, title = function(y, name, note) text(name, PAD, y + 16, 16, white, 'l', true) if note then text(note, W - PAD, y + 16, 10.5, grey, 'r', false, 'Liberation Sans') end rect(PAD, y + 22, W - 2 * PAD, 0.8, grey) dot(PAD + 2.5, y + 22.4, 2.6, white) dot(W - PAD - 2.5, y + 22.4, 2.6, white) end, graph = area_graph,
    -- yükselen balonlar
    bar = F.cells(11, function(x, y, h, c, a, i) local o = a == 0.96 and 2.4 or math.sin(i * 1.3 + second() * 0.8) * 1.6 oval(x + 5, y + 4.6 + o, 3.7, 4.2, c, a) line({ x + 5, y + 8.8 + o, x + 4.4, y + 12 + o * 0.4 }, c, 0.7, a) if a == 1 then oval(x + 3.8, y + 3 + o, 1, 1.3, hex('FFFFFF'), 0.8) end end, hex('3A3B40'), 0.96),
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, hex('3E4046') }, { 1, hex('8E8D88') } }) for i = 0, 5 do rect(172 + i * 46, 0, 24, 164, hex('2A2C31'), 0.65) F.wedge(184 + i * 46, 0, 12, 0, math.pi, hex('55565C')) end rect(0, 160, W, 40, hex('24252A')) for i = 0, 6 do poly({ 40 + i * 70, 200, 70 + i * 60, 160, 100 + i * 60, 160, 82 + i * 70, 200 }, hex('4A4B50'), 0.6) end
        local bob = math.sin(second() * 0.55) * 7 local cx, cy = 300, 66 + bob glow(cx, cy, 82, hex('FFFFFF'), 0.35) dot(cx, cy, 48, hex('8FB4C8')) glow(cx - 16, cy - 18, 40, hex('FFFFFF'), 0.6)
        within({ cx - 48, cy, cx - 34, cy - 34, cx, cy - 48, cx + 34, cy - 34, cx + 48, cy, cx + 34, cy + 34, cx, cy + 48, cx - 34, cy + 34 }, function() F.blob({ cx - 34, cy - 22, cx - 12, cy - 34, cx - 4, cy - 16, cx - 18, cy - 4, cx - 28, cy - 8 }, hex('EFEBDD')) F.blob({ cx - 16, cy + 4, cx - 2, cy + 8, cx - 8, cy + 34, cx - 16, cy + 24 }, hex('EFEBDD')) F.blob({ cx + 10, cy - 30, cx + 40, cy - 26, cx + 38, cy - 8, cx + 24, cy - 2, cx + 12, cy - 14 }, hex('EFEBDD')) F.blob({ cx + 10, cy, cx + 28, cy + 2, cx + 24, cy + 26, cx + 14, cy + 20 }, hex('EFEBDD')) end) ring(cx, cy, 48, dark, 1.4) for i = -1, 1 do at(cx, cy, 0, math.abs(i) * 0.5 + 0.001, 1, function() end) curve(cx - 46, cy + i * 18, cx - 20, cy + i * 24, cx + 20, cy + i * 24, cx + 46, cy + i * 18, dark, 0.7, 0.5) end poly({ cx - 4, cy + 53, cx + 4, cy + 53, cx, cy + 47 }, hex('8FB4C8'))
        at(300, 190, 0, 1.35, 1.35, function() local c = hex('0E0F12') F.blob({ -7, -14, -8, -30, 0, -34, 8, -30, 7, -14 }, c) dot(0, -39, 4.6, c) line({ -6, -30, -15, -40, -13, -52 }, c, 3) line({ 6, -30, 15, -40, 13, -52 }, c, 3) line({ -3, -15, -5, 0 }, c, 4.4) line({ 3, -15, 14, -8, 20, -14 }, c, 4.4) end)
        for i, x in ipairs({ 196, 216, 392 }) do line({ x, 200, x, 150 + i * 5 }, hex('0E0F12'), 2.4) rrect(x - 5, 134 + i * 5, 10, 18, 4, hex('0E0F12')) for k = 0, 2 do rect(x - 5, 139 + i * 5 + k * 4, 10, 1, grey) end end
        F.stamp(PAD - 2, 72, { size = 56, c = white, c2 = sky, c3 = hex('E2DFD6'), sub = 'C059' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('24252A') }, { 1, hex('121316') } }) end,
}
