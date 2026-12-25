-- The Green Mile (1999): yeşil koridor, kafes lambalar, süzülen ışık zerreleri, küçük fare
local _ENV = F.env()
local lime, lamp, cream = hex('8FCB7A'), hex('FFE3A0'), hex('EEF2E2')
theme {
    font = 'Bitstream Charter', data = 'Lato',
    text = cream, dim = hex('9DB59C'), label = lamp, accent = lamp, warn = hex('F5B04A'), crit = hex('FF7A66'),
    bars = { lime, lamp, hex('6FB0A0'), hex('A8A878'), hex('E8925A') }, net = { lime, lamp },
    names = { system = 'Block E', net = 'Letters Home', io = 'The Restraint Room', proc = 'On the Mile', weather = 'Louisiana Skies' },
    core = function(i) return 'Cell ' .. i end,
    title_h = 25, title = rule_title(lamp, hex('9DB59C'), hex('4E7A52'), nil, 16),
    graph = area_graph,
    -- ışıklı ampul dizisi
    bar = function(x, y, w, h, pct, c, ghost)
        local n, cy = w // 11, y + h / 2
        line({ x, cy, x + w - 4, cy }, hex('4E6A50'), 1.2)
        for i = 0, n - 1 do
            local p, bx = (i + 0.5) / n * 100, x + 4.5 + i * 11
            if p <= pct then glow(bx, cy, 9, c, 0.55) dot(bx, cy, 3.8, c) dot(bx - 1, cy - 1.1, 1.3, hex('FFFFFF'), 0.8)
            else dot(bx, cy, 3.4, p <= ghost and c or hex('1C3322'), p <= ghost and 0.4 or 1) ring(bx, cy, 3.4, hex('5E805F'), 0.8) end
        end
    end,
    clip = true, header_h = 192,
    header = function()
        -- perspektif koridor
        local vx, vy = 292, 84
        clip(0, 0, W, 192, function()
            rect(0, 0, W, 192, hex('1C2E20'))
            poly({ 0, 192, vx - 24, vy + 26, vx + 24, vy + 26, 520, 192 }, hex('3F8A4A'))
            for i = 0, 5 do local k = (i / 6) ^ 1.8 local y = vy + 26 + (192 - vy - 26) * k line({ vx - 24 - (vx - 24) * k, y, vx + 24 + (520 - vx - 24) * k, y }, hex('2A6236'), 1.2) end
            for i = -3, 3 do line({ vx + i * 7, vy + 26, vx + i * 80, 192 }, hex('2A6236'), 1) end
            poly({ 0, 0, vx - 24, vy - 30, vx + 24, vy - 30, 520, 0 }, hex('16251A'))
            rect(vx - 24, vy - 30, 48, 56, hex('5E8A5E')) rect(vx - 11, vy - 12, 22, 38, hex('24402A')) glow(vx, vy + 4, 60, lamp, 0.5)
            for i = 0, 3 do local k = (i + 1) / 4.4 for s = -1, 1, 2 do      -- hücre parmaklıkları
                local x = vx + s * (24 + 150 * k ^ 1.6) local top, bot = vy - 30 * (1 + k * 1.6), vy + 26 + 80 * k ^ 1.6 line({ x, top, x, bot }, hex('A9B8A0'), 1 + k * 2, 0.75) line({ x + s * 9 * k, top, x + s * 9 * k, bot }, hex('A9B8A0'), 1 + k * 2, 0.75) end end
            for i = 0, 2 do local k = 1 + i * 0.9 local y = vy - 26 - i * 17 glow(vx, y + 4, 26 * k, lamp, 0.8) poly({ vx - 5 * k, y, vx + 5 * k, y, vx + 8 * k, y + 4 * k, vx - 8 * k, y + 4 * k }, hex('0E1810')) oval(vx, y + 4 * k, 5 * k, 2.4 * k, hex('FFF8DC')) end
        end)
        grad(0, 0, 250, 192, { { 0, hex('0E1A12'), 0.85 }, { 0.7, hex('0E1A12'), 0.6 }, { 1, hex('0E1A12'), 0 } }, true)
        text(clock(), PAD - 2, 88, 60, cream, 'l', true) text(date('%A'), PAD, 114, 18, lamp, 'l', true, nil, true) text(date('%d %B %Y'), PAD, 133, 13.5, cream) text(up(), PAD, 151, 12, hex('BFD0BC'))
        -- makarayı iten fare
        local x = 30 + second() / 60 * 330
        dot(x + 20, 180, 6, hex('B8472E')) dot(x + 20, 180, 2.4, hex('F0D9A0')) oval(x, 181, 10, 5, hex('B5A08A')) dot(x + 8, 178, 4, hex('B5A08A')) dot(x + 5.6, 173.5, 2.6, hex('D8B8A4')) dot(x + 9.6, 177, 0.9, hex('17110F')) curve(x - 9, 182, x - 16, 184, x - 18, 176, x - 25, 179, hex('B5A08A'), 1.4)
        local r, t = random(29), second() for i = 1, 26 do dot((r(0, W) + t * 2) % W, (r(20, 190) - t * 1.5) % 190, r(0.6, 1.8), hex('FFF3C0'), r(0.25, 0.9)) end
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('1A2C1E') }, { 1, hex('0E1811') } }) glow(210, 260, 260, hex('2F5A38'), 0.4) end,
}
