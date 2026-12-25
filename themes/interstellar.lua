-- Interstellar (2014): bükülmüş ışık halkalı kara delik, dönen gemi, kum saati gibi akan zaman
local _ENV = F.env()
local gold, white, blue = hex('FFC57A'), hex('F5EFE6'), hex('8FB8D8')
theme {
    font = 'Lato Light', data = 'Lato',
    text = white, dim = hex('9C9AA0'), label = gold, accent = gold, warn = hex('FFA53A'), crit = hex('FF6A55'),
    bars = { gold, blue, hex('D8956A'), hex('9A96B8'), hex('FF9A5C') }, net = { gold, blue },
    names = { system = 'E N D U R A N C E', net = 'D E E P   S P A C E   L I N K', io = 'T E S S E R A C T', proc = 'C R E W', weather = 'B L I G H T   A N D   D U S T' },
    title_h = 24,
    title = function(y, name, note)
        text(name, PAD, y + 15, 12.5, gold, 'l', false, 'Lato Medium')
        if note then text(note, W - PAD, y + 15, 10.5, hex('9C9AA0'), 'r', false, 'Lato') end
        grad(PAD, y + 20, W - 2 * PAD, 1, { { 0, gold, 0 }, { 0.5, gold, 0.9 }, { 1, gold, 0 } }, true)
    end,
    graph = area_graph,
    -- yörünge çizgisi, ucunda parlayan cisim
    bar = function(x, y, w, h, pct, c, ghost)
        local cy, ex = y + h / 2, x + 3 + (w - 6) * pct / 100
        line({ x, cy, x + w, cy }, white, 0.8, 0.25)
        for i = 0, 10 do rect(x + (w - 1) * i / 10, cy - (i % 5 == 0 and 4 or 2), 0.9, i % 5 == 0 and 8 or 4, white, 0.3) end
        if ghost > pct then line({ x, cy, x + w * ghost / 100, cy }, c, 2, 0.4) end
        grad(x, cy - 1.4, math.max(1, ex - x), 2.8, { { 0, c, 0.25 }, { 1, c } }, true)
        glow(ex, cy, 9, c, 0.8) dot(ex, cy, 2.8, hex('FFFFFF'))
    end,
    header_h = 200,
    header = function()
        local cx, cy = 134, 92
        glow(cx, cy, 130, hex('C8641E'), 0.5)
        for i = 0, 10 do ring(cx, cy, 45 + i * 1.9, i < 4 and hex('FFF2D8') or hex('FFB45E'), 2, 0.85 - i * 0.075) end
        dot(cx, cy, 44, hex('000000')) ring(cx, cy, 45, hex('FFF6E4'), 1.4)
        -- önden geçen disk
        for i = 9, 0, -1 do oval(cx, cy + 5, 124 - i * 3, 1.4 + i * 0.95, i > 5 and hex('E8883A') or hex('FFDDA8'), 0.16 + i * 0.012) end
        oval(cx, cy + 5, 112, 2, hex('FFF6E4'), 0.95)
        -- dönen halka gemi
        at(350, 44, second() / 60 * 2 * math.pi * 3, 1, 1, function()
            ring(0, 0, 17, hex('C9CED6'), 1.4) for i = 0, 11 do local a = i * math.pi / 6 at(math.cos(a) * 17, math.sin(a) * 17, a, 1, 1, function() rect(-2.4, -3, 4.8, 6, i % 3 == 0 and hex('FFFFFF') or hex('9AA2AE')) end) end
            rect(-17, -0.8, 34, 1.6, hex('C9CED6')) rect(-4, -3, 8, 6, hex('E6E9EE'))
        end)
        text(clock(), 402, 142, 58, white, 'r')
        text(date('%A %d %B %Y'), 402, 163, 13, gold, 'r', false, 'Lato') text(up() .. ' here, years on Earth', 402, 181, 11.5, hex('B5B2B8'), 'r', false, 'Lato')
    end,
    paper = function(h)
        grad(0, 0, W, h, { { 0, hex('050508') }, { 1, hex('0C0D14') } })
        local r = random(41) for i = 1, 190 do dot(r(0, W), r(0, h), r(0.3, 1.1), i % 5 == 0 and gold or white, r(0.15, 0.8)) end
    end,
}
