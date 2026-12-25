-- The Lion King (1994): dev güneş, akasya, kayalık; bölümlerde pençe izi
local _ENV = F.env()
local sun, ember, earth = hex('FFC23C'), hex('F2662B'), hex('2A0F0A')
theme {
    font = 'URW Bookman', data = 'Lato',
    text = hex('FFEBC8'), dim = hex('CC9A72'), label = sun, accent = hex('FFD86A'), warn = hex('FF9A35'), crit = hex('FF6A48'),
    bars = { sun, hex('7FC1A0'), ember, hex('D59AC8'), hex('FF7E4A') }, net = { hex('7FC1A0'), sun },
    names = { system = 'Pride Rock', net = 'Morning Report', io = 'Elephant Graveyard', proc = 'Circle of Life', weather = 'Rain on the Savanna' },
    title_h = 25, title = function(y, name, note)
        text(name, PAD + 20, y + 15, 14, sun, 'l', true) if note then text(note, W - PAD, y + 15, 10.5, hex('CC9A72'), 'r', false, 'Lato') end
        oval(PAD + 7, y + 13, 5, 4, ember) for i = 0, 3 do oval(PAD + 0.5 + i * 4.4, y + 6.5 - ((i == 1 or i == 2) and 2 or 0), 1.9, 2.6, ember) end
        poly({ PAD, y + 21, W - PAD, y + 20.4, W - PAD, y + 21.4, PAD, y + 22.4 }, ember)
    end,
    -- zebra çizgili dolgu
    bar = F.tube { r = 5, track = hex('4A1D12'), over = function(x, y, l, h) for i = 0, l // 9 do poly({ x + i * 9 + 3, y, x + i * 9 + 5.5, y, x + i * 9 + 2, y + h, x + i * 9 + 1, y + h }, earth, 0.6) end end },
    clip = true, header_h = 196,
    header = function()
        grad(0, 0, W, 196, { { 0, hex('B8261C') }, { 0.55, hex('F2762B') }, { 1, hex('FFC24A') } })
        dot(284, 116, 76, hex('FFE27A')) glow(284, 116, 150, hex('FFE27A'), 0.6) for i = 0, 3 do rect(190, 112 + i * 14, 190, 2.5 + i, hex('F2902F'), 0.5) end
        F.hills(6, 160, 4, 196, earth, 1, 80, true)
        F.blob({ 300, 196, 310, 150, 296, 128, 236, 112, 232, 106, 290, 104, 350, 92, 400, 118, 440, 140, 440, 196 }, hex('1C0906'))      -- kayalık
        at(252, 106, 0, 1, 1, function() F.blob({ -12, 0, -12, -12, -4, -16, 10, -15, 14, 0, 11, 0, 9, -8, -6, -8, -8, 0 }, hex('1C0906')) dot(-11, -18, 7, hex('1C0906')) F.star(-11, -18, 10, hex('1C0906'), 1, 12, 0.75) poly({ -18, -19, -24, -15, -17, -13 }, hex('1C0906')) F.flow({ 12, -13, 20, -10, 22, -18 }, hex('1C0906'), 1.6) end)
        F.flow({ 176, 172, 180, 150, 172, 134 }, hex('1C0906'), 4) F.flow({ 180, 150, 192, 134 }, hex('1C0906'), 2.4) oval(172, 130, 40, 6, hex('1C0906')) oval(190, 123, 26, 5, hex('1C0906'))      -- akasya
        for i, p in ipairs({ { 180, 40 }, { 196, 48 }, { 212, 38 } }) do local f = second() % 2 * 2 F.flow({ p[1] - 7, p[2] - 3 + f, p[1] - 3, p[2] - 4, p[1], p[2], p[1] + 3, p[2] - 4, p[1] + 7, p[2] - 3 + f }, earth, 1.5) end
        F.stamp(PAD - 2, 68, { size = 56, c = hex('FFF3C8'), c2 = hex('FFE07A'), c3 = hex('FFF3D8'), sub = 'Lato' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('4A1710') }, { 1, hex('220B08') } }) end,
}
