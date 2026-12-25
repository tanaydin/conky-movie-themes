-- Casablanca (1942): sisli pist, uçak, palmiyeli kafe kemerleri; sepya
local _ENV = F.env()
local cream, sepia, dark = hex('F2E6CC'), hex('B79A6C'), hex('1B1611')
theme {
    font = 'URW Bookman', data = 'P052',
    text = cream, dim = hex('AE9C7E'), label = hex('E0C896'), accent = hex('FFE9B8'), warn = hex('E8A050'), crit = hex('EE7A60'),
    bars = { cream, hex('CDB182'), hex('A98F6A'), hex('8C7C68'), hex('D88A5A') }, net = { cream, sepia },
    names = { system = 'The Café Américain', net = 'Letters of Transit', io = 'The Piano', proc = 'The Usual Crowd', weather = 'Fog on the Runway' },
    core = function(i) return 'Table ' .. i end, title_h = 27,
    title = function(y, name, note) text(name, PAD, y + 16, 15, hex('E0C896'), 'l', true, nil, true) if note then text(note, W - PAD, y + 16, 11, hex('AE9C7E'), 'r', false, 'P052') end for i = 0, 18 do ring(PAD + 10 + i * 20, y + 27, 7, sepia, 0.9, 0.8, 1.25 * math.pi, 1.75 * math.pi) end end,
    graph = area_graph,
    -- rulet pulları
    bar = F.cells(9, function(x, y, h, c, a) dot(x + 4.2, y + h / 2, 4.2, c, a) if a == 1 then ring(x + 4.2, y + h / 2, 2.6, dark, 0.9, 0.7) end end, hex('3E3326'), 0.99),
    clip = true, header_h = 194,
    header = function()
        grad(0, 0, W, 194, { { 0, hex('3A3126') }, { 0.7, hex('9A8460') }, { 1, hex('6E5C42') } })
        local t = second() at(0, 0, 0, 1, 1, function() local a = math.sin(t / 60 * 4 * math.pi) * 0.5 at(396, 74, a, 1, 1, function() poly({ 0, 0, -300, -34, -300, 34 }, hex('FFF3D0'), 0.16) end) end) rect(391, 74, 10, 92, dark) rrect(385, 64, 22, 14, 2, dark) dot(396, 71, 4, hex('FFF8E0'))
        at(296, 126, 0, 1, 1, function()      -- çift motorlu uçak
            F.blob({ -74, 4, -66, -9, -20, -13, 40, -8, 72, -2, 74, 3, 30, 10, -40, 12 }, dark) poly({ 54, -3, 76, -30, 86, -30, 76, 1 }, dark) poly({ -30, 2, 36, 8, 30, 14, -40, 10 }, hex('0F0C09')) rrect(-46, 1, 26, 11, 5, dark) ring(-48, 6, 14, cream, 1, 0.5) line({ -30, 12, -30, 28 }, dark, 3) dot(-30, 30, 6, dark) line({ 66, 4, 68, 12 }, dark, 2) dot(68, 14, 3, dark) for i = 0, 6 do rect(-26 + i * 10, -6, 5, 5, hex('FFE9B0')) end poly({ -64, -7, -54, -10, -52, -5, -64, -3 }, hex('C9B48A')) end)
        rect(0, 166, W, 28, hex('4A3D2C')) F.man(172, 184, 1.2, hex('0F0C09'), { coat = true, hat = true }) F.man(198, 184, 1.08, hex('0F0C09'), { dress = true, hat = true })
        for i = 0, 7 do oval((i * 61 + t * 2) % 480 - 30, 164 + i % 3 * 10, 74, 11, hex('E9DCBC'), 0.22) end
        F.stamp(PAD - 2, 68, { size = 54, c = cream, c2 = hex('FFE9B8'), c3 = hex('F2E6CC'), sub = 'P052', tail = ', and always Paris' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('2E261C') }, { 1, hex('17120D') } }) for i = 0, 5 do F.flow({ W - 20, h - 10, W - 60 - i * 14, h - 90 + i * 18, W - 130 + i * 6, h - 70 + i * 22 }, sepia, 6, 0.05) end end,
}
