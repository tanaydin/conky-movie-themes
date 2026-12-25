-- WALL·E (2008): çöp kuleleri, dürbün gözlü robot, bottaki filiz, güneş şarjı
local _ENV = F.env()
local rust, yellow, leaf, dark = hex('C46A2C'), hex('F2B632'), hex('7CC24A'), hex('3B2416')
theme {
    font = 'Ubuntu', data = 'Ubuntu', radius = 10,
    text = hex('FBEBD2'), dim = hex('C99E78'), label = yellow, accent = hex('FFD466'), warn = hex('FFA13C'), crit = hex('FF6E50'),
    bars = { yellow, hex('6FC3D8'), leaf, hex('B9A28E'), hex('F0743A') }, net = { hex('6FC3D8'), yellow },
    names = { system = 'Solar Charge', net = 'Calling the Axiom', io = 'Compactor', proc = 'Directives', weather = 'Dust Storm Watch' },
    title_h = 25, title = function(y, name, note) for i = -1, 28 do clip(PAD - 6, y + 17, W - 2 * PAD + 12, 4, function() poly({ PAD + i * 16, y + 21, PAD + 6 + i * 16, y + 17, PAD + 14 + i * 16, y + 17, PAD + 8 + i * 16, y + 21 }, i % 2 == 0 and yellow or hex('1E120B')) end) end text(name, PAD, y + 13.5, 14.5, yellow, 'l', true) if note then text(note, W - PAD, y + 13.5, 10.5, hex('C99E78'), 'r') end end, note_y = 13.5,
    -- sıkıştırılmış küpler
    bar = F.cells(11, function(x, y, h, c, a) rect(x, y + 1, 9.4, 9.4, c, a) line({ x, y + 1, x + 9.4, y + 10.4 }, dark, 0.8, 0.5) line({ x + 2, y + 9, x + 8, y + 3 }, dark, 0.8, 0.35) rect(x, y + 1, 9.4, 1.2, hex('FFFFFF'), 0.25 * a) end, hex('5A3A24')),
    clip = true, header_h = 198,
    header = function()
        grad(0, 0, W, 198, { { 0, hex('D99A52') }, { 1, hex('F4D9A0') } }) glow(210, 60, 170, hex('FFF2CC'), 0.8)
        local r = random(18) for t = 0, 5 do local x, w_, n = 176 + t * 44, r(24, 38), math.floor(r(6, 14)) for k = 0, n do rect(x + r(-2, 2), 170 - k * 10, w_, 9.4, k % 2 == 0 and hex('B8824E') or hex('A87040'), 0.75) end end
        F.hills(16, 172, 5, 198, hex('9A5E30'), 1, 50, true)
        at(300, 184, 0, 1.12, 1.12, function() local e = second() % 8 < 4 and 0 or 3
            for _, x in ipairs({ -40, 22 }) do rrect(x, -26, 20, 28, 8, hex('2A1C14')) for i = 0, 3 do rect(x, -22 + i * 6, 20, 2, hex('5A4636')) end end rrect(-27, -52, 54, 44, 3, yellow) rect(-27, -40, 54, 2, hex('A8741A')) rect(-22, -48, 18, 5, dark) for i = 0, 3 do rect(4 + i * 5, -48, 3, 5, i < 3 and hex('FFF3A0') or dark) end for i = 0, 5 do rect(-20, -34 + i * 4, 40, 1.4, hex('C8901E')) end for i = 1, 5 do local k = r(0, 1) rect(-26 + r(0, 48), -50 + r(0, 38), 4, 2, rust, 0.7) end
            rect(-3, -66, 6, 15, hex('6A625A')) for s = -1, 1, 2 do at(s * 2, -72, s * 0.14, s, 1, function() F.blob({ 1, -8, 14, -13, 25, -7, 25, 5, 14, 10, 2, 7 }, hex('A8A29A')) dot(14, -1, 8, hex('17130F')) dot(14, -1, 4, hex('3A5A6A')) dot(16, -3 + e * 0.3, 1.7, hex('FFFFFF')) end) end
            line({ 27, -34, 44, -28, 50, -40 }, hex('8A8078'), 4) line({ -27, -34, -40, -30, -42, -18 }, hex('8A8078'), 4) end)
        at(368, 142, 0, 1, 1, function() F.blob({ -13, 6, -13, -14, 1, -14, 3, -3, 17, 0, 18, 7 }, hex('6A4326')) rect(-13, 5, 31, 3.4, hex('2A1A10')) F.flow({ -6, -13, -5, -22, -7, -31 }, leaf, 1.8) oval(-12, -30, 6, 2.8, leaf, 1, 0.5) oval(-1, -32, 6, 2.8, leaf, 1, -0.5) oval(0, -23, 5, 2.3, hex('5E9E38'), 1, -0.3) end)
        F.stamp(PAD - 2, 72, { size = 58, c = dark, c2 = hex('9A3E14'), c3 = dark, tail = ', 700 years to go' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('5E3820') }, { 1, hex('2E1B10') } }) end,
}
