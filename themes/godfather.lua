-- The Godfather (1972): kukla ipleri, gül, siyah ve krem
local _ENV = F.env()
local cream, red, gold = hex('F3EBDD'), hex('B3141E'), hex('C6A15B')
local function rose(x, y, s)
    at(x, y, 0, s, s, function()
        curve(0, 8, 4, 26, -4, 40, 2, 58, hex('2F5A33'), 2.4)
        oval(9, 34, 10, 4, hex('37693B'), 1, -0.5)
        oval(-8, 44, 10, 4, hex('2F5A33'), 1, 0.5)
        for i = 0, 5 do local a = i * math.pi / 3 oval(math.cos(a) * 8, math.sin(a) * 7, 9, 8, hex('8E0F18')) end
        for i = 0, 4 do local a = i * 1.257 + 0.5 oval(math.cos(a) * 5, math.sin(a) * 4.5, 7, 6, red) end
        for i = 0, 3 do ring(0, -0.5, 2 + i * 2.3, hex('5E070E'), 1.1, 0.9, i * 1.3, i * 1.3 + 4) end
    end)
end
theme {
    font = 'C059', data = 'P052',
    text = cream, dim = hex('AFA18B'), label = gold, accent = hex('E8C37A'), warn = hex('F0A648'), crit = hex('FF6B61'),
    bars = { cream, gold, hex('B98B5E'), hex('9C8B78'), hex('D0453F') }, net = { gold, hex('D0453F') },
    names = { system = 'The Family', net = 'The Five Families', io = 'Olive Oil Business', proc = 'Offers You Can’t Refuse', weather = 'Sicily & New York' },
    title_h = 24, title = rule_title(cream, hex('AFA18B'), hex('5B4A33'), nil, 14.5),
    graph = area_graph,
    -- ip ve ucunda gül
    bar = function(x, y, w, h, pct, c, ghost)
        local cy, ex = y + h / 2 + 0.5, x + 4 + (w - 8) * pct / 100
        line({ x, cy, x + w, cy }, hex('5B4A33'), 1)
        if ghost > pct then line({ x, cy, x + w * ghost / 100, cy }, c, 2, 0.45) end
        line({ x, cy, ex, cy }, c, 3)
        dot(ex, cy, 4.6, hex('8E0F18')) dot(ex, cy, 3, red) ring(ex, cy, 1.5, hex('5E070E'), 0.8, 1, 0.5, 5)
    end,
    header_h = 172,
    header = function()
        glow(200, 90, 210, hex('6B3E1E'), 0.45)
        -- kukla tahtası: saat ve yazılar ipe asılı
        local sway = math.sin(second() * 0.7) * 1.5
        at(150, 26, 0.06 + sway * 0.01, 1, 1, function()
            rrect(-104, -5, 208, 9, 3, hex('8A5B34')) rrect(-104, -5, 208, 3, 2, hex('B88150'))
            rrect(-6, -16, 12, 34, 3, hex('7A4E2B'))
        end)
        for i, x in ipairs({ 52, 98, 202, 248 }) do line({ x, 22 + i * 3 - 4, x + sway - (150 - x) * 0.08, 62 }, cream, 0.8, 0.75) end
        text(clock(), 150 + sway, 114, 68, cream, 'c', true)
        text(date(), 150, 138, 13.5, gold, 'c', false, nil, true)
        text(up(), 150, 156, 11.5, hex('AFA18B'), 'c')
        rose(356, 78, 1.35)
    end,
    paper = function(h)
        rect(0, 0, W, h, hex('0D0A08'))
        glow(210, h * 0.55, 420, hex('2E1C10'), 0.7)
        frame(6, 6, W - 12, h - 12, 3, hex('5B4A33'), 1)
    end,
}
