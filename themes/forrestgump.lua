-- Forrest Gump (1994): mavi gökte süzülen tüy, otobüs durağındaki bank, bitmeyen yol
local _ENV = F.env()
local navy, sky, red = hex('14304A'), hex('CFE6F5'), hex('C8322B')
theme {
    font = 'Quicksand', data = 'Lato',
    text = navy, dim = hex('4F6E88'), label = hex('1F5C8C'), accent = hex('A82620'), warn = hex('A85400'), crit = hex('B8180F'),
    bars = { red, hex('2F7FB8'), hex('4E8F4A'), hex('8A6FB0'), hex('D9772A') }, net = { hex('2F7FB8'), red },
    names = { system = 'Run, Computer, Run', net = 'Letters to Jenny', io = 'Shrimping Boat', proc = 'Box of Chocolates', weather = 'Bus Stop Weather' },
    title_h = 25, title = rule_title(hex('1F5C8C'), hex('4F6E88'), hex('7FB0D0'), nil, 15.5),
    graph = area_graph,
    -- kutudaki çikolatalar
    mark = function(i, x, y)
        local c = { hex('5A2E17'), hex('8A4A24'), hex('3E1E10') }
        rrect(x, y - 10, 12, 11, i % 2 == 0 and 5.5 or 2.5, c[i % 3 + 1]) curve(x + 3, y - 6, x + 5, y - 9, x + 7, y - 2, x + 9.5, y - 6, hex('F0D9BC'), 1.1)
        return 19
    end,
    -- şerit çizgili yol, ucunda koşan ayakkabı
    bar = function(x, y, w, h, pct, c, ghost)
        rrect(x, y + 1, w, h - 2, 4, hex('8FA3B2'))
        if ghost > pct then rrect(x, y + 1, w * ghost / 100, h - 2, 4, c, 0.4) end
        if pct > 0 then rrect(x, y + 1, math.max(8, w * pct / 100), h - 2, 4, c) end
        for i = 0, w // 11 do rect(x + 5 + i * 11, y + h / 2 - 0.6, 5, 1.2, hex('FFFFFF'), i * 11 + 10 < w and 0.8 or 0) end
        local ex = x + math.max(7, math.min(w - 5, w * pct / 100))
        poly({ ex - 7, y - 1, ex - 2, y - 1, ex + 1, y + 4, ex + 7, y + 6, ex + 7, y + 9, ex - 7, y + 9 }, hex('FFFFFF'))
        line({ ex - 6, y + 9.5, ex + 7, y + 9.5 }, navy, 1.6) line({ ex - 4, y + 7, ex + 1, y + 3 }, red, 1.6)
    end,
    header_h = 180,
    header = function()
        grad(0, 0, W, 180, { { 0, hex('5FA8D8') }, { 1, hex('E2F1F8') } })
        for _, c in ipairs({ { 60, 40 }, { 356, 70 }, { 250, 26 } }) do for i = -2, 2 do oval(c[1] + i * 16, c[2] - (2 - math.abs(i)) * 4, 18, 10, hex('FFFFFF'), 0.65) end end
        rect(0, 162, W, 18, hex('8DB56A')) rect(0, 170, W, 10, hex('C9C4B8'))
        -- bank
        for i = 0, 2 do rect(24, 122 + i * 7, 112, 4.5, hex('F7F7F2')) end
        rect(20, 146, 120, 5, hex('F7F7F2'))
        for _, x in ipairs({ 30, 126 }) do rect(x, 118, 4, 56, hex('3E5A6E')) end
        rect(58, 130, 18, 16, hex('8A5A33')) frame(62, 126, 10, 6, 2, hex('5E3A1E'), 1.6)
        -- tüy
        local t = second() / 60 * 2 * math.pi
        at(150 + math.sin(t * 2) * 34, 66 + math.cos(t * 3) * 20, 0.5 + math.sin(t * 4) * 0.5, 1, 1, function()
            for i = 0, 12 do line({ -22 + i * 3.6, 0, -26 + i * 3.6, -7 + i * 0.35 }, hex('FFFFFF'), 2.4) line({ -22 + i * 3.6, 0, -26 + i * 3.6, 7 - i * 0.35 }, hex('F2F6FA'), 2.4) end
            curve(-28, 1, -10, -2, 12, 2, 32, 5, hex('9FB6C6'), 1.3)
        end)
        text(clock(), 404, 118, 62, hex('FFFFFF'), 'r', true) text(clock(), 402, 116, 62, navy, 'r', true)
        text(date('%A'), 402, 138, 16, hex('A82620'), 'r', true) text(date('%d %B %Y') .. ', ' .. up(), 402, 155, 12, navy, 'r', false, 'Lato')
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('E2F1F8') }, { 1, hex('F6F3EA') } }) end,
}
