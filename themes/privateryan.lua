-- Saving Private Ryan (1998): gri şafakta çıkarma sahili, telsiz mesajı, askerî şablon yazı
local _ENV = F.env()
local khaki, olive, bone = hex('C9BC8E'), hex('5E6442'), hex('E9E4D2')
theme {
    font = 'Liberation Sans Narrow', data = 'DejaVu Sans Condensed', radius = 4,
    text = bone, dim = hex('A5A58C'), label = khaki, accent = hex('F0DC9A'), warn = hex('F0A848'), crit = hex('FF735C'),
    bars = { khaki, hex('9DAA6E'), hex('B08E5C'), hex('8C98A0'), hex('D8764A') }, net = { hex('9DAA6E'), hex('D8A05A') },
    names = { system = 'COMPANY STATUS', net = 'FIELD RADIO', io = 'SUPPLY LINES', proc = 'SQUAD ROSTER', weather = 'CHANNEL CROSSING' },
    title_h = 24,
    title = function(y, name, note)
        rect(PAD - 6, y + 1, 5, 19, khaki) grad(PAD - 1, y + 1, W - 2 * PAD + 7, 19, { { 0, olive }, { 1, olive, 0.1 } }, true)
        text(name, PAD + 6, y + 16, 15, bone, 'l', true)
        if note then text(note, W - PAD, y + 15, 10.5, hex('C2C2A8'), 'r', false, 'DejaVu Sans Condensed') end
    end,
    -- künye plakası: perçinli, kabartmalı
    bar = function(x, y, w, h, pct, c, ghost)
        rrect(x, y, w, h, 3, hex('20241A')) frame(x + 0.5, y + 0.5, w - 1, h - 1, 3, hex('7C8262'), 0.8)
        local n = (w - 6) // 7
        for i = 0, n - 1 do local p = (i + 0.5) / n * 100 if p <= pct or p <= ghost then rect(x + 3.5 + i * 7, y + 2.5, 5, h - 5, c, p <= pct and 1 or 0.35) end end
    end,
    clip = true, header_h = 188,
    header = function()
        grad(0, 0, W, 188, { { 0, hex('6E7876') }, { 0.6, hex('B4B5A4') }, { 1, hex('8E8C78') } })
        for i = 1, 8 do oval(i * 58 - 40, 22 + i * 19 % 40, 70, 13, hex('4E5856'), 0.25) end
        rect(0, 122, W, 40, hex('5F6B6A')) for i = 0, 15 do line({ i * 29, 128 + i * 11 % 28, i * 29 + 16, 128 + i * 11 % 28 }, hex('C2C8BE'), 1, 0.5) end
        -- çıkarma botu
        local b = math.sin(second() / 2) * 1.5
        at(312, 122 + b, 0.02, 1, 1, function() poly({ -44, -10, 46, -16, 46, 12, -34, 12 }, hex('3A4238')) poly({ -44, -10, -52, -18, -46, 2, -34, 12 }, hex('4A5446')) rect(20, -26, 16, 12, hex('3A4238')) for i = 0, 5 do dot(-28 + i * 9, -13, 4, hex('2A3028')) oval(-28 + i * 9, -15, 4.8, 3, hex('4A5238')) end end)
        poly({ 0, 188, 0, 156, 130, 162, 280, 154, 420, 160, 420, 188 }, hex('8A7E60'))
        for _, x in ipairs({ 232, 292, 384 }) do for a = 0, 2 do at(x, 160, a * math.pi / 3 + 0.4, 1, 1, function() rect(-17, -2, 34, 4, hex('2A2C26')) end) end end
        text(clock(), PAD - 2, 80, 66, hex('23281F'), 'l', true) text(date('%A'):upper(), PAD, 101, 17, hex('23281F'), 'l', true) text(date('%d %b %Y'):upper(), PAD, 118, 14, hex('23281F'), 'l', true) text(up(), PAD, 179, 12, hex('23281F'), 'l', true, 'DejaVu Sans Condensed')
        -- künyeler
        curve(352, 0, 356, 24, 372, 26, 376, 34, hex('D8DAD2'), 1.4) curve(404, 0, 396, 20, 384, 26, 378, 34, hex('D8DAD2'), 1.4)
        for i, p in ipairs({ { 370, 56, 0.25 }, { 384, 58, -0.12 } }) do at(p[1], p[2], p[3], 1, 1, function() rrect(-13, -22, 26, 44, 11, hex('A8ACA4')) frame(-13, -22, 26, 44, 11, hex('5E625A'), 1.2) dot(0, -16, 2.2, hex('4A4E46')) for l = 0, 3 do rect(-8, -7 + l * 6, l == 3 and 9 or 16, 1.8, hex('5E625A')) end end) end
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('33382A') }, { 1, hex('1B1E16') } }) local r = random(19) for i = 1, 26 do oval(r(0, W), r(190, h), r(20, 60), r(10, 26), i % 2 == 0 and hex('454B33') or hex('14170F'), 0.3, r(-0.6, 0.6)) end end,
}
