-- The Silence of the Lambs (1991): karanlıkta güve, cam hücre, kadife bordo
local _ENV = F.env()
local pale, wine, moth = hex('EADFD2'), hex('8E1C2C'), hex('D9A45E')
local function wing(s)
    at(0, 0, 0, s, 1, function()
        poly({ 2, -14, 30, -34, 62, -38, 74, -26, 66, -6, 44, 6, 8, 6 }, hex('5A3A22')) poly({ 6, -10, 32, -28, 58, -32, 67, -23, 60, -8, 40, 1, 10, 2 }, hex('8A5C34'))
        poly({ 4, 4, 40, 8, 50, 20, 42, 34, 24, 36, 8, 22 }, hex('C98F3C')) line({ 10, 14, 26, 26, 44, 24 }, hex('5A3A22'), 3)
        for i = 0, 4 do line({ 6, -8 + i * 2, 32 + i * 9, -28 + i * 7 }, hex('3A2414'), 1, 0.8) end
        oval(40, -17, 5, 4, hex('E8C78A')) dot(40, -17, 2, hex('2A170C'))
    end)
end
theme {
    font = 'URW Bookman', data = 'Lato',
    text = pale, dim = hex('A8958C'), label = moth, accent = hex('F0BE78'), warn = hex('F0A040'), crit = hex('FF6E6E'),
    bars = { hex('C23A4A'), moth, hex('A88A78'), hex('7E7088'), hex('E8705A') }, net = { moth, hex('C23A4A') },
    names = { system = 'Behavioral Science', net = 'Quid Pro Quo', io = 'Storage Unit', proc = 'Persons of Interest', weather = 'Field Conditions' },
    core = function(i) return 'Cell ' .. i end,
    title_h = 25,
    title = function(y, name, note)
        at(PAD + 8, y + 11, 0, 0.12, 0.17, function() wing(1) wing(-1) end) rect(PAD + 7.2, y + 7, 1.8, 9, pale)
        text(name, PAD + 23, y + 16, 14, pale, 'l', false)
        if note then text(note, W - PAD, y + 15.5, 10.5, hex('A8958C'), 'r', false, 'Lato') end
        rect(PAD, y + 21, W - 2 * PAD, 1, wine)
    end,
    graph = area_graph,
    -- kan kırmızısı şarap dolu tüp
    bar = function(x, y, w, h, pct, c, ghost)
        rrect(x, y + 1, w, h - 2, 4.5, hex('FFFFFF'), 0.07)
        clip(x, y, w * ghost / 100, h, function() rrect(x + 1, y + 2, w - 2, h - 4, 3.5, c, 0.35) end)
        clip(x, y, w * pct / 100, h, function() rrect(x + 1, y + 2, w - 2, h - 4, 3.5, c) end)
        frame(x + 0.5, y + 1, w - 1, h - 2, 4.5, pale, 0.9, 0.55) line({ x + 6, y + 3.6, x + w - 6, y + 3.6 }, hex('FFFFFF'), 1, 0.4)
    end,
    header_h = 190,
    header = function()
        glow(120, 92, 170, hex('6E1C28'), 0.75)
        local f = second() % 2 == 0 and 1 or 0.86
        at(112, 92, -0.12, 1.12, 1.12, function()
            wing(f) wing(-f)
            for i = 0, 6 do oval(0, i * 6 - 2, 6.5 - i * 0.7, 3.8, i % 2 == 0 and hex('3A2414') or hex('C98F3C')) end
            oval(0, -12, 8, 10, hex('2A170C')) oval(0, -13, 4.6, 5.6, hex('E8D8B0'), 0.85) dot(-1.8, -14, 1.1, hex('2A170C')) dot(1.8, -14, 1.1, hex('2A170C'))
            curve(-2, -21, -8, -32, -14, -34, -20, -33, hex('8A5C34'), 1.4) curve(2, -21, 8, -32, 14, -34, 20, -33, hex('8A5C34'), 1.4)
        end)
        text(clock(), 402, 92, 54, pale, 'r') text(date('%A'), 402, 118, 17, moth, 'r', false, nil, true) text(date('%d %B %Y'), 402, 137, 13, pale, 'r', false, 'Lato') text(up(), 402, 154, 11.5, hex('A8958C'), 'r', false, 'Lato')
        -- cam bölmenin hava delikleri
        for i = 0, 25 do ring(PAD + 5 + i * 14.8, 176, 2.6, pale, 0.9, 0.35) end
    end,
    paper = function(h)
        grad(0, 0, W, h, { { 0, hex('1C0B10') }, { 1, hex('0E0709') } })
        poly({ 250, 0, 330, 0, 90, h, 10, h }, hex('FFFFFF'), 0.022) poly({ 350, 0, 370, 0, 130, h, 110, h }, hex('FFFFFF'), 0.022)
    end,
}
