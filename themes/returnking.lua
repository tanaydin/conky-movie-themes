-- The Return of the King (2003): dağa oyulmuş beyaz şehir, ak ağaç ve yedi yıldız
local _ENV = F.env()
local silver, gold = hex('E9EEF4'), hex('E2C274')
local function branch(x, y, a, len, depth)
    local x2, y2 = x + math.cos(a) * len, y + math.sin(a) * len
    line({ x, y, x2, y2 }, silver, depth * 0.8)
    if depth > 1 then
        branch(x2, y2, a - 0.45, len * 0.74, depth - 1) branch(x2, y2, a + 0.4, len * 0.74, depth - 1)
    else dot(x2, y2, 1.6, hex('FFFFFF')) end
end
local function star(x, y, r, c, a)
    local p = {}
    for i = 0, 9 do local d, t = i % 2 == 0 and r or r * 0.42, i * math.pi / 5 - math.pi / 2 p[#p + 1], p[#p + 2] = x + math.cos(t) * d, y + math.sin(t) * d end
    poly(p, c, a)
end
theme {
    font = 'FreeSerif', data = 'FreeSerif',
    text = hex('F2F4F7'), dim = hex('A9B4C4'), label = hex('D6DEE9'), accent = gold, warn = hex('F2A65A'), crit = hex('FF7F70'),
    bars = { hex('DCE4EE'), hex('A9C1DE'), gold, hex('A394C4'), hex('E58D5C') }, net = { hex('BFD3EA'), gold },
    names = { system = 'The White City', net = 'The Beacons Are Lit', io = 'Hall of Records', proc = 'The Fellowship', weather = 'East and West' },
    title_h = 25,
    title = function(y, name, note)
        text(name, PAD + 20, y + 16, 17, silver, 'l', true)
        star(PAD + 7, y + 11, 7, gold)
        if note then text(note, W - PAD, y + 16, 12, hex('A9B4C4'), 'r', false, nil, true) end
        grad(PAD, y + 21, W - 2 * PAD, 1.2, { { 0, gold }, { 1, gold, 0.1 } }, true)
    end,
    graph = area_graph,
    -- kılıç: kabza, balçak ve namlu
    bar = function(x, y, w, h, pct, c, ghost)
        local cy, bx, len = y + h / 2, x + 15, w - 15
        dot(x + 2, cy, 2.4, gold) rect(x + 3, cy - 1.5, 9, 3, hex('8A6A3A')) rrect(x + 11, y - 0.5, 3, h + 1, 1.5, gold)
        local function blade(l, col, a) if l > 5 then poly({ bx, cy - 3, bx + l - 6, cy - 3, bx + l, cy, bx + l - 6, cy + 3, bx, cy + 3 }, col, a) end end
        blade(len, hex('3A4658'))
        if ghost > pct then blade(len * ghost / 100, c, 0.4) end
        blade(math.max(6, len * pct / 100), c)
        if pct > 6 then line({ bx + 2, cy, bx + len * pct / 100 - 7, cy }, hex('FFFFFF'), 0.9, 0.8) end
    end,
    header_h = 180,
    header = function()
        grad(0, 0, W, 180, { { 0, hex('2A3E5E') }, { 0.6, hex('C99B78') }, { 1, hex('F0CF9A') } })
        poly({ 230, 180, 300, 60, 336, 22, 362, 50, 420, 96, 420, 180 }, hex('56607A'))
        poly({ 316, 42, 336, 22, 352, 40, 340, 50 }, hex('E8EDF5'), 0.8)
        -- yedi kat sur
        for i = 0, 6 do
            local w, y = 190 - i * 22, 172 - i * 13
            rect(420 - w + i * 3, y - 11, w, 13, i % 2 == 0 and hex('F3F1EA') or hex('DDDCD8'))
            for k = 0, w // 9 do rect(420 - w + i * 3 + k * 9, y - 14, 5, 4, hex('F3F1EA')) end
        end
        poly({ 392, 80, 398, 26, 404, 80 }, hex('FFFFFF'))
        glow(398, 26, 22, hex('FFF4CC'), 0.9)
        grad(0, 0, 290, 180, { { 0, hex('0D1420'), 0.7 }, { 0.6, hex('0D1420'), 0.6 }, { 1, hex('0D1420'), 0 } }, true)
        for i = 0, 6 do local a = math.pi + (i + 0.5) * math.pi / 7 star(60 + math.cos(a) * 40, 84 + math.sin(a) * 62, 4.6, hex('FFFFFF'), (second() + i) % 7 == 0 and 0.45 or 1) end
        branch(62, 168, -math.pi / 2, 26, 5)
        text(clock(), 116, 88, 52, hex('FFFFFF'), 'l', true)
        text(date('%A'), 114, 114, 19, gold, 'l', true, nil, true)
        text(date('%d %B %Y'), 114, 133, 14, hex('E9EEF4'))
        text(up(), 114, 151, 13, hex('C5CFDC'))
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('18212F') }, { 1, hex('0E131C') } }) frame(5, 5, W - 10, h - 10, 5, hex('6E7E94'), 1, 0.7) end,
}
