-- The Fellowship of the Ring (2001): tepenin altındaki yuvarlak kapı, altın yüzük, parşömen harita
local _ENV = F.env()
local ink, green, gold = hex('3A2713'), hex('4C7A2E'), hex('C58A1C')
theme {
    font = 'URW Bookman', data = 'URW Bookman',
    text = ink, dim = hex('6E5535'), label = hex('3F5F22'), accent = hex('7A3A0C'), warn = hex('A04A00'), crit = hex('AA1F12'),
    bars = { green, hex('B5762A'), hex('7D8C3A'), hex('8A6A9A'), hex('B4532A') }, net = { green, hex('B5762A') },
    names = { system = 'The Shire', net = 'The Road Goes Ever On', io = 'The Red Book', proc = 'Party Guests', weather = 'Skies over the Hill' },
    title_h = 25,
    title = function(y, name, note)
        text(name, PAD, y + 16, 15, hex('3F5F22'), 'l', true)
        if note then text(note, W - PAD, y + 16, 10.5, hex('6E5535'), 'r', false, nil, true) end
        for i = 0, 37 do local x = PAD + i * 10 line({ x, y + 21 + i % 2 * 2, x + 10, y + 21 + (i + 1) % 2 * 2 }, hex('8A6A3C'), 1) end
    end,
    graph = area_graph,
    -- sarmaşık üzerinde ilerleyen altın yüzük
    bar = function(x, y, w, h, pct, c, ghost)
        local cy, ex = y + h / 2, x + 5 + (w - 10) * pct / 100
        line({ x, cy, x + w, cy }, hex('BFA06A'), 1.6)
        if ghost > pct then line({ x, cy, x + w * ghost / 100, cy }, c, 3, 0.4) end
        line({ x, cy, ex, cy }, c, 3.4)
        for lx = x + 8, ex - 9, 13 do oval(lx, cy - 3, 4, 1.9, c, 1, -0.6) oval(lx + 6, cy + 3, 4, 1.9, c, 1, -0.6) end
        ring(ex, cy, 4.6, hex('8A5A0C'), 3.6) ring(ex, cy, 4.6, hex('F2C24A'), 2)
    end,
    clip = true, header_h = 180,
    header = function()
        grad(0, 0, W, 180, { { 0, hex('8CC4E0') }, { 0.7, hex('F3E7B8') }, { 1, hex('F3E7B8') } })
        glow(356, 34, 60, hex('FFF7C0'), 0.9)
        oval(330, 190, 190, 62, hex('8FB356')) oval(70, 214, 270, 124, hex('6F9E3C')) oval(92, 214, 200, 108, hex('5D8C31'))
        local r = random(21)
        for i = 1, 26 do local x = r(4, 270) dot(x, r(150, 176), 1.8, i % 3 == 0 and hex('F6D84C') or i % 3 == 1 and hex('F4F4EC') or hex('E8728A')) end
        -- yuvarlak kapı
        dot(104, 136, 35, hex('8B6B42')) dot(104, 136, 30, hex('2F6B34'))
        for i = -3, 3 do line({ 104 + i * 8, 136 - math.sqrt(900 - (i * 8) ^ 2), 104 + i * 8, 136 + math.sqrt(900 - (i * 8) ^ 2) }, hex('234F27'), 1.2) end
        ring(104, 136, 30, hex('1F4522'), 1.5) dot(104, 136, 3.6, hex('F2C24A'))
        for _, x in ipairs({ 50, 160 }) do dot(x, 142, 9.5, hex('8B6B42')) dot(x, 142, 7, hex('FFD873')) rect(x - 0.7, 135, 1.4, 14, hex('8B6B42')) rect(x - 7, 141.3, 14, 1.4, hex('8B6B42')) end
        rect(134, 86, 9, 22, hex('8B5A3A'))
        local t = second()
        for i = 0, 2 do dot(140 + math.sin((t + i * 3) / 3) * 4 + i * 4, 78 - i * 13, 5 + i * 2, hex('FFFFFF'), 0.5 - i * 0.13) end
        text(clock(), 402, 82, 56, ink, 'r', true)
        text(date('%A'), 402, 106, 17, hex('3F5F22'), 'r', true, nil, true)
        text(date('%d %B %Y'), 402, 124, 12.5, ink, 'r')
        text(up(), 402, 141, 11.5, ink, 'r')
    end,
    paper = function(h)
        rect(0, 0, W, h, hex('EBD9AE'))
        glow(60, h * 0.4, 260, hex('F7ECCB'), 0.8) glow(380, h * 0.8, 260, hex('D9BC82'), 0.7)
        frame(6, 6, W - 12, h - 12, 4, hex('8A6A3C'), 1.4)
    end,
}
