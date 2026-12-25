-- Seven Samurai (1954): pirinç kâğıdında sumi-e mürekkebi, yedi işaretli sancak, yağmur
local _ENV = F.env()
local ink, red, paper_c = hex('1A1715'), hex('B3261C'), hex('EFE8D8')
theme {
    font = 'Noto Serif CJK JP', data = 'Noto Serif', radius = 2,
    text = ink, dim = hex('665C50'), label = ink, accent = red, warn = hex('9A5200'), crit = red,
    bars = { hex('2A2522'), hex('4E4640'), hex('6B6056'), hex('857A6E'), hex('8E2A20') }, net = { hex('2A2522'), red },
    names = { system = '村  Village', net = '風  Wind', io = '米  Rice', proc = '侍  Samurai', weather = '雨  Rain' },
    title_h = 27,
    title = function(y, name, note)
        text(name, PAD, y + 17, 15, ink, 'l', true)
        if note then text(note, W - PAD, y + 17, 10.5, hex('665C50'), 'r', false, 'Noto Serif') end
        poly({ PAD, y + 23, W * 0.3, y + 21.4, W * 0.7, y + 22.6, W - PAD, y + 23.4, W * 0.7, y + 24.2, W * 0.3, y + 25 }, ink)
    end,
    graph = area_graph,
    -- yedi savaşçının işareti; sonuncusu üçgen
    mark = function(i, x, y, c) if i < 7 then ring(x + 5, y - 4.4, 4, ink, 1.8) else poly({ x + 5, y - 9.5, x + 10, y, x, y }, ink) end return 19 end,
    -- tek fırça darbesi, ucu kuruyarak dağılır
    bar = function(x, y, w, h, pct, c, ghost)
        rect(x, y + h - 1.5, w, 0.7, hex('A89C8A'))
        local function brush(l, a)
            if l < 2 then return end
            local r = random(math.floor(x * 3 + y)) local body = l * 0.82
            poly({ x, y + 3, x + 4, y + 0.5, x + body * 0.5, y + 1.6, x + body, y + 1, x + body + 2, y + h - 3, x + body * 0.4, y + h - 1.6, x + 3, y + h - 2 }, c, a)
            for i = 0, 5 do rect(x + body - 2, y + 1.4 + i * 1.3, (l - body) * r(0.35, 1) + 2, 0.9, c, a) end
        end
        if ghost > pct then brush(w * ghost / 100, 0.28) end
        brush(w * pct / 100, 1)
    end,
    header_h = 194,
    header = function()
        dot(250, 72, 46, red)
        for i = 0, 3 do poly({ 0, 190, 0, 150 - i * -8, 60 + i * 30, 112 + i * 14, 130 + i * 44, 156 + i * 6, 220 + i * 30, 132 + i * 13, 330, 160 + i * 4, 420, 138 + i * 11, 420, 190 }, ink, 0.12 + i * 0.05) end
        -- sancak: altı daire, bir üçgen
        rect(360, 14, 3, 172, ink) rect(360, 18, 46, 2.4, ink) rect(364, 22, 40, 128, hex('F8F3E6')) frame(364, 22, 40, 128, 0, ink, 1.4)
        for i = 0, 5 do ring(374 + i % 2 * 20, 38 + i // 2 * 19, 6, ink, 2.6) end poly({ 384, 92, 393, 107, 375, 107 }, ink)
        line({ 370, 118, 398, 118 }, ink, 1.6) text('田', 384, 143, 21, ink, 'c', true)
        -- tepedeki yedi siluet
        for i = 0, 6 do at(196 + i * 21, 172 + i % 2 * 3, 0, 1, 1, function() poly({ -5, 8, -4, -8, 4, -8, 6, 8 }, ink) dot(0, -11, 3.4, ink) if i % 3 == 0 then poly({ -8, -11, 0, -17, 8, -11 }, ink) end line({ 4, -4, 9 + i % 2 * 3, -26 + i % 3 * 5 }, ink, 1.3) end) end
        text(clock(), PAD - 2, 84, 58, ink, 'l', true) text(date('%A'), PAD, 110, 17, red, 'l', true) text(date('%d %B %Y'), PAD, 130, 13, ink, 'l', false, 'Noto Serif') text(up(), PAD, 148, 11.5, ink, 'l', false, 'Noto Serif')
    end,
    paper = function(h)
        rect(0, 0, W, h, paper_c) local r = random(31)
        for i = 1, 90 do local x, y = r(0, W), r(0, h) line({ x, y, x + r(-16, 16), y + r(-5, 5) }, hex('B8AA8E'), 0.6, 0.45) end
        glow(330, h * 0.7, 220, hex('D9CDB2'), 0.6)
    end,
    overlay = function(h) local r = random(second() + 3) for i = 1, 26 do local x, y, l = r(0, W), r(0, 180), r(14, 34) line({ x, y, x - l * 0.22, y + l }, ink, 0.7, 0.25) end end,
}
