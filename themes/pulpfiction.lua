-- Pulp Fiction (1994): yıpranmış ucuz roman kapağı, açılınca parlayan çanta
local _ENV = F.env()
local yellow, red, black = hex('FFD21F'), hex('D8261C'), hex('15110E')
theme {
    font = 'League Spartan', data = 'Liberation Sans', radius = 2,
    text = hex('FFF3D0'), dim = hex('C9B48A'), label = yellow, accent = yellow, warn = hex('FF9B2F'), crit = hex('FF6B5A'),
    bars = { red, yellow, hex('E8772A'), hex('B5523A'), hex('FF8A3C') }, net = { yellow, red },
    names = { system = 'ROYALE WITH CPU', net = 'PHONE CALLS', io = 'THE GOLD WATCH', proc = 'THE BONNIE SITUATION', weather = 'OUTSIDE THE DINER' },
    title_h = 26,
    title = function(y, name, note, i)
        at(PAD, y + 11, i % 2 == 0 and 0.006 or -0.006, 1, 1, function() rect(-4, -11, 226, 21, i % 2 == 0 and yellow or red) text(name, 5, 5.5, 14.5, i % 2 == 0 and black or hex('FFF3D0'), 'l', true) end)
        if note then text(note, W - PAD, y + 16, 10.5, hex('C9B48A'), 'r', false, 'Liberation Sans') end
    end,
    -- kaba baskı noktaları
    bar = function(x, y, w, h, pct, c, ghost)
        rect(x, y, w, h, hex('3A2A1E'))
        if ghost > pct then rect(x, y, w * ghost / 100, h, c, 0.35) end
        rect(x, y, w * pct / 100, h, c)
        clip(x, y, w * pct / 100, h, function() for i = 0, w // 5 do for k = 0, 2 do dot(x + i * 5 + k % 2 * 2.5, y + 2 + k * 4, 1.1, black, 0.35) end end end)
        frame(x, y, w, h, 0, hex('FFF3D0'), 1, 0.55)
    end,
    clip = true, header_h = 186,
    header = function()
        rect(0, 0, W, 186, yellow)
        for i = 0, 11 do local a = i * math.pi / 6 + 0.1 poly({ 312, 124, 312 + math.cos(a) * 420, 124 + math.sin(a) * 420, 312 + math.cos(a + 0.26) * 420, 124 + math.sin(a + 0.26) * 420 }, hex('F5A800'), 0.55) end
        rect(0, 0, W, 34, black)
        text('PULP MONITOR', 14, 25, 23, yellow, 'l', true) text('10¢', 406, 25, 21, hex('FFF3D0'), 'r', true)
        text(clock(), 12, 112, 78, red, 'l', true)
        text(date('%A'):upper(), 16, 138, 19, black, 'l', true)
        text(date('%d %B %Y'), 16, 156, 14, black, 'l', true)
        text(up(), 16, 173, 13, black)
        -- çanta
        local g = 0.75 + math.sin(second() * 1.3) * 0.2
        glow(318, 106, 86, hex('FFFBE0'), g)
        poly({ 262, 128, 274, 82, 372, 82, 382, 128 }, hex('2A1B12')) poly({ 270, 124, 280, 88, 366, 88, 374, 124 }, hex('FFE98A'), g)
        rrect(258, 126, 128, 44, 5, hex('1D130D')) frame(261, 129, 122, 38, 4, hex('6B4A30'), 1.2)
        rect(276, 125, 14, 8, hex('C9A24A')) rect(354, 125, 14, 8, hex('C9A24A'))
        frame(306, 140, 32, 12, 5, hex('6B4A30'), 3)
        local r = random(4)      -- kapaktaki aşınmalar
        for i = 1, 34 do rect(r(0, W), r(34, 186), r(1, 9), r(0.6, 1.6), hex('FFF7D8'), 0.55) end
    end,
    paper = function(h) rect(0, 0, W, h, black) local r = random(8) for i = 1, 90 do rect(r(0, W), r(186, h), r(1, 14), 0.7, hex('FFF3D0'), 0.08) end end,
}
