-- Requiem for a Dream (2000): genişleyen göz bebeği, Coney Island iskelesi, bölünmüş ekran, dört mevsim
local _ENV = F.env()
local iris, amber, night, white, red = hex('5FB0C8'), hex('F2B45A'), hex('10141C'), hex('EEF2F4'), hex('E04A4A')
theme {
    font = 'Quicksand', data = 'Lato', radius = 3,
    text = white, dim = hex('8C9CAC'), label = iris, accent = amber, warn = hex('F2A04A'), crit = hex('FF6A62'),
    bars = { iris, amber, hex('A9C4A0'), hex('9A90B8'), red }, net = { iris, red },
    names = { system = 'Summer', net = 'Fall', io = 'Winter', proc = 'Lux Aeterna', weather = 'Coney Island' },
    title_h = 26, title = function(y, name, note) rect(PAD - 6, y + 2, (W - 2 * PAD) / 2 + 4, 19, hex('1E2A38')) rect(W / 2 + 2, y + 2, (W - 2 * PAD) / 2 + 4, 19, hex('19222E')) text(name, PAD, y + 16.5, 15.5, white, 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, hex('8C9CAC'), 'r', false, 'Lato') end rect(PAD - 6, y + 20, (W - 2 * PAD) / 2 + 4, 1.4, iris) rect(W / 2 + 2, y + 20, (W - 2 * PAD) / 2 + 4, 1.4, amber) end,
    -- göz bebeği yüzdeyle büyür, çizgi hızla akar
    bar = function(x, y, w, h, pct, c, ghost)
        local r = random(math.floor(x * 2 + y)) local cy, l = y + h / 2, (w - 14) * pct / 100 dot(x + 5.5, cy, 5.5, white) dot(x + 5.5, cy, 4.6, c) dot(x + 5.5, cy, 0.9 + pct / 100 * 3.2, night) for i = 0, 3 do rect(x + 14, y + 1.2 + i * 2.6, w - 14, 1, hex('2A3646')) if ghost > pct then rect(x + 14, y + 1.2 + i * 2.6, (w - 14) * ghost / 100, 1, c, 0.4) end rect(x + 14, y + 0.9 + i * 2.6, l * r(0.9, 1), 1.7, c) end rect(x + 14 + l - 1, y, 2, h, white, pct > 0 and 0.9 or 0)
    end,
    clip = true, header_h = 202,
    header = function()
        rect(0, 0, W, 202, night) grad(0, 0, 206, 202, { { 0, hex('F0C48A') }, { 0.62, hex('8FB8C4') }, { 1, hex('3E6E80') } })      -- sol: iskele; sağ: göz
        clip(0, 0, 206, 202, function() for i = 0, 5 do rect(0, 142 + i * 10, 206, 1.4, white, 0.35) end poly({ 96, 132, 112, 132, 170, 202, 40, 202 }, hex('5A4638')) for i = 0, 8 do local k = (i / 8) ^ 1.7 line({ 97 - k * 56, 133 + k * 69, 111 + k * 58, 133 + k * 69 }, hex('3A2C22'), 0.8 + k * 2) end for i = 0, 4 do local k = (i / 4) ^ 1.6 line({ 97 - k * 56, 133 + k * 60, 97 - k * 56, 124 + k * 38 }, hex('3A2C22'), 1 + k * 2) line({ 111 + k * 58, 133 + k * 60, 111 + k * 58, 124 + k * 38 }, hex('3A2C22'), 1 + k * 2) end F.man(104, 142, 0.42, hex('C8323A'), { dress = true }) end)
        rect(206, 0, 4, 202, night) local cx, cy = 316, 101 clip(210, 0, 210, 202, function() rect(210, 0, 210, 202, hex('EADFD6')) for i = 0, 11 do local a = i * 0.55 F.flow({ cx + math.cos(a) * 96, cy + math.sin(a) * 96, cx + math.cos(a + 0.1) * 116, cy + math.sin(a + 0.1) * 116, cx + math.cos(a - 0.05) * 150, cy + math.sin(a - 0.05) * 150 }, red, 0.9, 0.55) end
            dot(cx, cy, 90, hex('1E4A5C')) dot(cx, cy, 87, iris) for i = 0, 89 do local a = i * math.pi / 45 line({ cx + math.cos(a) * 42, cy + math.sin(a) * 42, cx + math.cos(a + 0.03) * (70 + i * 7 % 17), cy + math.sin(a + 0.03) * (70 + i * 7 % 17) }, i % 3 == 0 and hex('E3F2C8') or hex('2E7A94'), 1.3, 0.7) end local p = 38 + num('cpu cpu0') * 0.32 + math.sin(second() * 1.4) * 2 dot(cx, cy, p, hex('07090D')) dot(cx - 22, cy - 26, 11, white, 0.92) dot(cx + 20, cy + 24, 4.6, white, 0.6) poly({ 210, 0, 420, 0, 420, 22, 316, 6, 210, 26 }, hex('C9A894')) end)
        text(clock(), PAD - 4, 66, 52, hex('23303A'), 'l', true) text(date('%A'), PAD - 2, 89, 17, hex('A8322E'), 'l', true) text(date('%d %B %Y'), PAD - 2, 107, 13, hex('23303A'), 'l', true) text(up(), PAD - 2, 122, 11.5, hex('23303A'), 'l', true)
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('151C27') }, { 1, hex('0B0E14') } }) rect(W / 2 - 0.4, 202, 0.8, h, white, 0.05) end,
}
