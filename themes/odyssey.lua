-- The Odyssey (2026): siyah-kızıl vazo resmi, tahta at, kürekli gemi, dalgalar
local _ENV = F.env()
local clay, black, cream = hex('D9783C'), hex('17100D'), hex('F2DDB4')
local function meander(x, y, w_, s, c) for i = 0, w_ // (s * 6) do local X = x + i * s * 6 line({ X, y + s * 4, X, y, X + s * 4, y, X + s * 4, y + s * 2.8, X + s * 2, y + s * 2.8, X + s * 2, y + s * 1.6 }, c, s * 0.7) line({ X, y + s * 4, X + s * 6, y + s * 4 }, c, s * 0.7) end end
theme {
    font = 'P052', data = 'Lato', upper = true, radius = 0,
    text = hex('F5DFC0'), dim = hex('C08E66'), label = clay, accent = hex('FFB070'), warn = hex('F2B24A'), crit = hex('FF7A5A'),
    bars = { clay, hex('6FA8B4'), cream, hex('A98A72'), hex('F06A3A') }, net = { hex('6FA8B4'), clay },
    names = { system = 'Ithaca', net = 'Song of the Sirens', io = 'Belly of the Horse', proc = 'The Suitors', weather = 'Wrath of Poseidon' },
    core = function(i) return 'Oar ' .. (({ 'α', 'β', 'γ', 'δ', 'ε', 'ζ', 'η', 'θ' })[i] or i) end, title_h = 29,
    title = function(y, name, note) text(name, PAD, y + 15, 14.5, clay, 'l', true) if note then text(note, W - PAD, y + 15, 9.5, hex('C08E66'), 'r', false, 'Lato') end clip(PAD, y + 18, W - 2 * PAD, 8, function() meander(PAD, y + 19, W - 2 * PAD, 1.5, clay) end) end,
    -- kıvrılan dalgalar
    bar = F.cells(12, function(x, y, h, c, a) curve(x, y + h - 1, x + 5, y + h - 1, x + 4, y + 1, x + 9, y + 1.5, c, 2, a) ring(x + 8, y + 4.8, 2.4, c, 1.5, a, -1.6, 2.6) line({ x, y + h - 0.6, x + 12, y + h - 0.6 }, c, 1.2, a) end, hex('5A3524')),
    clip = true, header_h = 200,
    header = function()
        rect(0, 0, W, 200, clay) clip(0, 0, W, 20, function() rect(0, 0, W, 18, black) meander(2, 4, W, 2.6, clay) end)
        at(338, 164, 0, 1, 1, function()      -- tahta at
            local c = black F.blob({ -46, -40, -44, -66, -10, -72, 24, -70, 36, -52, 30, -38, -10, -36 }, c) F.blob({ 14, -60, 22, -96, 36, -118, 60, -104, 62, -96, 46, -96, 40, -78, 34, -48 }, c) poly({ 32, -114, 34, -126, 42, -114 }, c) for i = 0, 5 do poly({ 14 + i * 3, -72 - i * 8, 8 + i * 3, -80 - i * 8, 22 + i * 3, -80 - i * 8 }, c) end
            for _, x in ipairs({ -40, -26, 14, 28 }) do poly({ x, -44, x + 11, -44, x + 8, -4, x + 2, -4 }, c) end rect(-54, -6, 98, 7, c) for _, x in ipairs({ -40, 30 }) do dot(x, 6, 11, c) ring(x, 6, 7, clay, 1.4) for k = 0, 2 do local q = second() / 60 * 6.283 + k * 1.047 line({ x - math.cos(q) * 7, 6 - math.sin(q) * 7, x + math.cos(q) * 7, 6 + math.sin(q) * 7 }, clay, 1) end end
            F.flow({ -45, -60, -56, -40, -50, -20 }, c, 6) rect(-24, -60, 16, 14, clay) rect(-22, -58, 12, 10, c) dot(48, -104, 2, clay) for i = 0, 3 do F.flow({ -36 + i * 18, -66, -34 + i * 18, -54, -36 + i * 18, -42 }, clay, 0.9) end end)
        at(210, 164, 0, 0.94, 0.94, function() F.blob({ -52, -12, -40, 4, 30, 4, 52, -18, 44, -4, 32, 10, -40, 10, -58, -4 }, black) line({ 0, 0, 0, -58 }, black, 2.6) F.blob({ -24, -52, 0, -56, 26, -52, 22, -26, 0, -20, -20, -26 }, black) for i = 0, 7 do line({ -34 + i * 9, 4, -40 + i * 9, 18 }, black, 1.6) end dot(42, -6, 3, clay) for i = 0, 2 do line({ -18, -46 + i * 8, 20, -46 + i * 8 }, clay, 1) end end)
        rect(0, 178, W, 22, black) for i = 0, 27 do curve(i * 16, 195, i * 16 + 7, 195, i * 16 + 4, 183, i * 16 + 11, 184, cream, 1.8) ring(i * 16 + 10, 188, 3, cream, 1.4, 1, -1.6, 2.6) end
        F.stamp(PAD - 2, 76, { size = 54, c = black, c2 = cream, c3 = black, upper = true, sub = 'P052', tail = ' from home' })
    end,
    paper = function(h) rect(0, 0, W, h, black) for _, x in ipairs({ 5, W - 7 }) do rect(x, 200, 2, h, clay, 0.7) end end,
}
