-- Gladiator (2000): Kolezyum, buğday tarlasında gezen rüzgâr, gladius
local _ENV = F.env()
local gold, blood, sand = hex('E9BE62'), hex('B3362A'), hex('F3E4C4')
theme {
    font = 'P052', data = 'Lato', upper = true,
    text = sand, dim = hex('B79E78'), label = gold, accent = hex('FFD67A'), warn = hex('F29A3E'), crit = hex('FF6C56'),
    bars = { hex('D3D7DB'), gold, hex('C98A55'), hex('A89A88'), hex('E0604A') }, net = { gold, hex('E0604A') },
    names = { system = 'Colosseum', net = 'Roads to Rome', io = 'The Armory', proc = 'Gladiators', weather = 'Wheat Fields' },
    core = function(i) return 'Leg. ' .. ({ 'I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII' })[i] or i end,
    title_h = 25, title = function(y, name, note)
        text(name, PAD, y + 15, 14, gold, 'l', true) if note then text(note, W - PAD, y + 15, 9.5, hex('B79E78'), 'r', false, 'Lato') end
        rect(PAD, y + 19.5, W - 2 * PAD, 1.5, blood) rect(PAD, y + 22, W - 2 * PAD, 0.6, gold)
    end,
    mark = function(i, x, y) text(({ 'I', 'II', 'III', 'IV', 'V', 'VI', 'VII' })[i], x + 9, y, 10.5, gold, 'c', true) return 25 end,
    -- gladius: kabza, siper, sivri uç
    bar = function(x, y, w, h, pct, c, ghost)
        local cy, l = y + h / 2, 14 + (w - 14) * pct / 100
        rect(x + 13, cy - 0.5, w - 13, 1, hex('6B5236')) if ghost > pct then rect(x + 13, cy - 2, (w - 14) * ghost / 100, 4, c, 0.4) end
        dot(x + 2.5, cy, 2.8, gold) rect(x + 4, cy - 1.6, 7, 3.2, hex('7A4A2B')) rect(x + 10.5, cy - 4.5, 2.6, 9, gold)
        poly({ x + 13, cy - 3, x + math.max(14, l - 6), cy - 3, x + l, cy, x + math.max(14, l - 6), cy + 3, x + 13, cy + 3 }, c) rect(x + 13, cy - 0.4, math.max(1, l - 18), 0.8, hex('4A3A2A'), 0.6)
    end,
    clip = true, header_h = 192,
    header = function()
        grad(0, 0, W, 192, { { 0, hex('6E7F8C') }, { 0.55, hex('E8B36A') }, { 1, hex('D08A3E') } }) glow(290, 100, 150, hex('FFE9B0'), 0.7)
        for t = 0, 2 do      -- kemer sıraları, sağ taraf yıkık
            local y, x0 = 58 + t * 30, 188 + t * 0 rect(x0 + (t == 0 and 0 or 0), y, t == 0 and 130 or t == 1 and 178 or 220, 30, hex('B98E5E')) rect(x0 - 3, y, t == 0 and 134 or t == 1 and 182 or 226, 3, hex('8A6440'))
            for i = 0, (t == 0 and 6 or t == 1 and 9 or 11) do local x = x0 + 9 + i * 18.6 if x < x0 + (t == 0 and 120 or t == 1 and 168 or 214) then rect(x - 5, y + 14, 10, 14, hex('4E3420')) dot(x, y + 14, 5, hex('4E3420')) end end
        end
        F.hills(4, 152, 5, 192, hex('B9822E'), 1, 60, true)
        local r, t = random(17), second()
        for i = 1, 170 do local x, y = r(0, W), r(158, 200) local b = math.sin(t * 0.8 + x / 40) * 4 local hh = r(14, 30) line({ x, y, x + b, y - hh }, i % 3 == 0 and hex('F6D27A') or hex('8E5E1E'), 1.1) oval(x + b, y - hh, 1.5, 4.2, i % 3 == 0 and hex('FFE29A') or hex('D09A3A'), 1, b * 0.06) end
        text(clock(), PAD - 2, 72, 62, hex('3A2413'), 'l', true) text(date('%A'):upper(), PAD, 97, 17, blood, 'l', true) text(date('%d %B %Y'), PAD, 116, 14, hex('3A2413'), 'l', true) text(up(), PAD, 133, 12, hex('3A2413'))
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('3A2718') }, { 1, hex('1C120B') } }) local r = random(2) for i = 1, 160 do rect(r(0, W), r(192, h), r(1, 3), 0.8, gold, 0.13) end end,
}
