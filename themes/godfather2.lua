-- The Godfather Part II (1974): solda 1917'nin sepya limanı, sağda göl kıyısında soğuk mavi akşam
local _ENV = F.env()
local sepia, brown, lake = hex('E9CF9C'), hex('4A3018'), hex('8FB6CC')
theme {
    font = 'P052', data = 'P052',
    text = hex('F2E4C8'), dim = hex('B8A78A'), label = sepia, accent = hex('F0C878'), warn = hex('F2A44E'), crit = hex('FF7E6B'),
    bars = { hex('D9A95C'), hex('7FA9C2'), hex('B98850'), hex('6D8FA8'), hex('C96F4A') }, net = { hex('E0B062'), hex('8AB6D0') },
    names = { system = 'Father and Son', net = 'Ellis Island', io = 'Genco Import', proc = 'Keep Your Friends Close', weather = 'Old World, New World' },
    title_h = 24,
    title = function(y, name, note)
        grad(PAD, y + 20, W - 2 * PAD, 1.5, { { 0, hex('D9A95C') }, { 0.5, hex('8A7A66') }, { 1, hex('6F9CB8') } }, true)
        text(name, PAD, y + 15, 14.5, sepia, 'l', true, nil, true)
        if note then text(note, W - PAD, y + 15, 11, lake, 'r', false, nil, true) end
    end,
    graph = area_graph,
    bar = function(x, y, w, h, pct, c, ghost)      -- iki kuşak: sepyadan maviye
        rect(x, y + 2, w, h - 4, hex('1B1713'), 0.8)
        if ghost > pct then rect(x, y + 2, w * ghost / 100, h - 4, c, 0.35) end
        clip(x, y, w * pct / 100, h, function() grad(x, y + 2, w, h - 4, { { 0, c }, { 1, hex('5F8FB0') } }, true) end)
        for i = 1, 3 do rect(x + w * i / 4, y, 1, h, hex('F2E4C8'), 0.35) end
        rect(x + w * pct / 100 - 1, y, 2.5, h, hex('F2E4C8'))
    end,
    header_h = 176,
    header = function()
        -- sol: liman ve buharlı gemi
        clip(0, 0, 210, 176, function()
            grad(0, 0, 210, 176, { { 0, hex('F0D9A8') }, { 0.65, hex('D4A868') }, { 1, hex('8A5F33') } })
            for i = 0, 5 do local x, h = 4 + i * 17, 14 + i * 7 % 23 rect(x, 122 - h, 14, h, hex('A9793F'), 0.7) end
            rect(0, 122, 210, 54, hex('7A5228'))
            for i = 0, 8 do line({ i * 27 % 200, 134 + i * 4, i * 27 % 200 + 22, 134 + i * 4 }, hex('C99C5C'), 1, 0.6) end
            local bob = math.sin(second() / 3)
            at(118, 118 + bob, 0, 1, 1, function()
                poly({ -62, 0, 74, 0, 62, 18, -52, 18 }, brown)
                rect(-42, -12, 88, 12, hex('EBD3A2')) rect(-30, -20, 62, 8, hex('EBD3A2'))
                for i = 0, 8 do dot(-36 + i * 9.5, -6, 1.8, brown) end
                for i = 0, 2 do rect(-22 + i * 20, -40, 9, 20, brown) rect(-22 + i * 20, -36, 9, 4, sepia) oval(-30 + i * 20, -50 - i * 3, 18, 7, brown, 0.35) end
            end)
        end)
        -- sağ: göl, kayık ve dağlar
        clip(210, 0, 210, 176, function()
            grad(210, 0, 210, 120, { { 0, hex('16283A') }, { 1, hex('55829C') } })
            poly({ 210, 122, 250, 78, 288, 108, 330, 66, 372, 104, 420, 74, 420, 122 }, hex('22384A'))
            poly({ 320, 76, 330, 66, 341, 76, 333, 80 }, hex('B8CEDA'), 0.7)
            grad(210, 122, 210, 54, { { 0, hex('3C647C') }, { 1, hex('101E2A') } })
            local r = random(5)
            for i = 1, 16 do local x = r(214, 400) line({ x, r(126, 172), x + 12, r(126, 172) }, hex('9CC0D2'), 0.8, 0) rect(x, r(128, 172), r(8, 24), 1, hex('9CC0D2'), 0.35) end
            poly({ 330, 138, 382, 138, 374, 147, 338, 147 }, hex('0A121A'))
            dot(352, 128, 4, hex('0A121A')) rect(348, 131, 9, 8, hex('0A121A'))
        end)
        rect(209, 0, 2, 176, hex('F2E4C8'), 0.8)
        text(date('%H'), 196, 72, 68, hex('3A2410'), 'r', true)
        text(date('%M'), 224, 72, 68, hex('E3EFF6'), 'l', true)
        text(date('%A'), 14, 166, 14, hex('FFF0D0'), 'l', true, nil, true)
        text(date('%d %B %Y'), 408, 166, 12.5, hex('E3EFF6'), 'r')
        text(up(), 196, 166, 11.5, hex('FFF0D0'), 'r')
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('2E2115') }, { 0.5, hex('211C1A') }, { 1, hex('131E29') } }, true) end,
}
