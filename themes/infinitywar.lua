-- Avengers: Infinity War (2018): altı renkli taş, turuncu gezegen, küle dönüşen kenarlar
local _ENV = F.env()
local gold, violet = hex('E8B04A'), hex('9A6AE0')
local GEM = { hex('B06CF0'), hex('4A9CF5'), hex('F2453A'), hex('FF9A2E'), hex('58D06A'), hex('FFE04A') }
theme {
    font = 'Lato Black', data = 'Lato',
    text = hex('F5E9DC'), dim = hex('B098A8'), label = gold, accent = hex('FFD27A'), warn = hex('FFA03C'), crit = hex('FF6650'),
    bars = { GEM[1], GEM[2], GEM[5], GEM[6], GEM[4] }, net = { GEM[2], GEM[4] },
    names = { system = 'POWER', net = 'SPACE', io = 'REALITY', proc = 'SOUL', weather = 'TIME' }, title_h = 25,
    title = function(y, name, note, i) local c = GEM[i] glow(PAD + 6, y + 10.5, 17, c, 0.7) poly({ PAD + 6, y + 2, PAD + 13, y + 7.5, PAD + 11, y + 16, PAD + 6, y + 19, PAD + 1, y + 16, PAD - 1, y + 7.5 }, c) poly({ PAD + 6, y + 2, PAD + 13, y + 7.5, PAD + 6, y + 9, PAD - 1, y + 7.5 }, hex('FFFFFF'), 0.45)
        text(name, PAD + 21, y + 15.5, 14.5, c) if note then text(note, W - PAD, y + 15, 10.5, hex('B098A8'), 'r', false, 'Lato') end grad(PAD + 20, y + 20.5, W - 2 * PAD - 20, 1.2, { { 0, c }, { 1, c, 0 } }, true) end,
    -- ucu küle dağılan çubuk
    bar = function(x, y, w, h, pct, c, ghost)
        rect(x, y + h / 2 - 0.5, w, 1, c, 0.3) if ghost > pct then rect(x, y + 2, w * ghost / 100, h - 4, c, 0.3) end local l = w * pct / 100 if l < 2 then return end local b = l * 0.72 rect(x, y + 1.5, b, h - 3, c)
        local r = random(math.floor(x + y * 3)) for i = 1, 26 do local k = r() local s = 2.6 * (1 - k) + 0.7 rect(x + b + k * (l - b + 5), y + 1.5 + r() * (h - 3 - s) - k * 2 * r(), s, s, c, 1 - k * 0.6) end
    end,
    clip = true, header_h = 196,
    header = function()
        grad(0, 0, W, 196, { { 0, hex('2A1236') }, { 0.6, hex('A8452E') }, { 1, hex('F09A4A') } }) F.stars(20, 50, 0, 0, W, 90, hex('FFFFFF')) dot(352, 46, 30, hex('5A2A4A')) ring(352, 46, 44, hex('E8B07A'), 2, 0.4) F.wedge(352, 46, 30, -0.6, 2.2, hex('D8804A'), 0.6)
        F.hills(26, 156, 14, 196, hex('6A2A22'), 1, 34) F.hills(27, 176, 7, 196, hex('32131A'), 1, 40)
        at(286, 182, 0, 0.94, 0.94, function()      -- altın eldiven
            F.blob({ -30, 10, -26, -34, -32, -62, 28, -64, 26, -34, 32, 10 }, hex('8E5A1E')) F.blob({ -24, 8, -20, -34, -26, -58, 22, -60, 20, -34, 25, 8 }, gold) for i = 0, 2 do rect(-26, -8 - i * 9, 52, 2.2, hex('8E5A1E')) end
            for i = 0, 3 do rrect(-29 + i * 15, -96 + ({ 5, 0, 1, 8 })[i + 1], 13, 42, 5, hex('8E5A1E')) rrect(-27.5 + i * 15, -94 + ({ 5, 0, 1, 8 })[i + 1], 10, 38, 4, gold) rect(-29 + i * 15, -78, 13, 2, hex('8E5A1E')) end at(34, -52, 0.5, 1, 1, function() rrect(-6, -22, 13, 36, 6, hex('8E5A1E')) rrect(-4.5, -20, 10, 32, 5, gold) end)
            for i = 0, 3 do glow(-22.5 + i * 15, -57, 13, GEM[i + 1], 0.9) oval(-22.5 + i * 15, -57, 4.6, 4, GEM[i + 1]) end glow(33, -44, 13, GEM[5], 0.9) oval(33, -44, 4, 4.4, GEM[5]) glow(-2, -40, 24, GEM[6], 0.9) oval(-2, -40, 8, 7, GEM[6]) oval(-4, -42, 3, 2, hex('FFFFFF'), 0.8) end)
        local r, t = random(66), second() for i = 1, 70 do local k = (r() + t / 60 * 3) % 1 rect(318 + k * 110 + r(-10, 10), 130 - k * 90 + r(-26, 26), 3.4 * (1 - k) + 0.6, 3.4 * (1 - k) + 0.6, i % 3 == 0 and gold or hex('E08A5A'), 1 - k) end
        F.stamp(PAD - 2, 72, { size = 58, c = hex('FFF0DC'), c2 = hex('FFD27A'), c3 = hex('F5DCC8'), sub = 'Lato', tail = ', in balance' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('32131A') }, { 0.4, hex('22122A') }, { 1, hex('120A18') } }) end,
}
