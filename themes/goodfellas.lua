-- Goodfellas (1990): gece kulübü neonu, kırmızı deri, kadeh ve oyun kâğıdı
local _ENV = F.env()
local neon, blue, cream = hex('FF4A5A'), hex('5CC8FF'), hex('FBEFE2')
local function tube(s, x, y, size, c, align, face)
    for i = -1, 1, 2 do for k = -1, 1, 2 do text(s, x + i * 1.6, y + k * 1.6, size, c, align, true, face, false, 0.28) end end
    text(s, x, y, size, c, align, true, face) text(s, x, y, size, hex('FFFFFF'), align, true, face, false, 0.45)
end
theme {
    font = 'Z003', data = 'URW Gothic',
    text = cream, dim = hex('C0989A'), label = hex('FFB0A8'), accent = hex('FFD27A'), warn = hex('FFB347'), crit = hex('FF7A8A'),
    bars = { neon, blue, hex('FFD27A'), hex('C78CFF'), hex('FF8A4A') }, net = { blue, neon },
    names = { system = 'The Back Room', net = 'Payphone', io = 'Truck Shipments', proc = 'The Crew', weather = 'Outside the Club' },
    title_h = 27,
    title = function(y, name, note, i)
        tube(name, PAD, y + 18, 23, i % 2 == 0 and blue or neon, 'l')
        if note then text(note, W - PAD, y + 17, 10.5, hex('C0989A'), 'r', false, 'URW Gothic') end
        rect(PAD, y + 23, W - 2 * PAD, 0.8, hex('C0989A'), 0.4)
    end,
    graph = area_graph,
    bar = function(x, y, w, h, pct, c, ghost)      -- neon tüp
        local cy = y + h / 2
        frame(x, y + 1, w, h - 2, 5, hex('C0989A'), 0.8, 0.4)
        if ghost > pct then line({ x + 5, cy, x + 5 + (w - 10) * ghost / 100, cy }, c, 3, 0.35) end
        local ex = x + 5 + (w - 10) * pct / 100
        line({ x + 5, cy, ex, cy }, c, 9, 0.25) line({ x + 5, cy, ex, cy }, c, 4.6) line({ x + 5, cy, ex, cy }, hex('FFFFFF'), 1.4, 0.8)
    end,
    header_h = 186,
    header = function()
        glow(180, 84, 220, hex('B01428'), 0.6)
        frame(22, 22, 268, 116, 26, neon, 9, 0.2) frame(22, 22, 268, 116, 26, neon, 3.4) frame(31, 31, 250, 98, 19, blue, 5, 0.2) frame(31, 31, 250, 98, 19, blue, 1.8)
        tube(clock(), 156, 98, 62, hex('FFE2B8'), 'c', 'URW Gothic')
        tube(date('%A'), 156, 122, 20, neon, 'c')
        text(date('%d %B %Y') .. ',  ' .. up(), 156, 160, 13, cream, 'c', false, 'URW Gothic')
        -- maça ası
        at(330, 62, -0.22, 1, 1, function() rrect(-21, -30, 42, 60, 4, hex('F7F1E6')) text('A', -17, -14, 15, hex('17110F'), 'l', true, 'C059') poly({ 0, -13, 13, 5, 0, 5, -13, 5 }, hex('17110F')) dot(-6.5, 6, 6.6, hex('17110F')) dot(6.5, 6, 6.6, hex('17110F')) poly({ 0, 4, 5, 18, -5, 18 }, hex('17110F')) end)
        at(366, 66, 0.16, 1, 1, function() rrect(-21, -30, 42, 60, 4, hex('F7F1E6')) text('K', -17, -14, 15, hex('C0202C'), 'l', true, 'C059') dot(-6, -4, 7, hex('C0202C')) dot(6, -4, 7, hex('C0202C')) poly({ -12.4, -1, 12.4, -1, 0, 16 }, hex('C0202C')) end)
        -- kadeh
        poly({ 330, 118, 372, 118, 351, 142 }, blue, 0.22) poly({ 336, 124, 366, 124, 351, 142 }, hex('FFD27A'), 0.85)
        line({ 330, 118, 351, 142, 372, 118 }, cream, 1.3) line({ 351, 142, 351, 166 }, cream, 1.6) line({ 338, 167, 364, 167 }, cream, 1.8) dot(356, 122, 4, hex('8FB04A')) dot(357, 122, 1.4, hex('D8302A'))
    end,
    paper = function(h)
        grad(0, 0, W, h, { { 0, hex('3A0A14') }, { 1, hex('1A060C') } })
        for r = 0, h // 44 + 1 do for i = 0, 7 do      -- kapitone deri
            local x, y = i * 60 + r % 2 * 30 - 15, r * 44
            line({ x, y, x + 30, y + 44 }, hex('000000'), 1.3, 0.3) line({ x, y, x - 30, y + 44 }, hex('000000'), 1.3, 0.3) dot(x, y, 2.4, hex('6E1A28'), 0.7)
        end end
    end,
}
