-- Return of the Jedi (1983): orman ayı, dev sedirler arasında uçan motor, yeşil kılıç
local _ENV = F.env()
local saber, moon, forest, bark, gold = hex('6CF07A'), hex('E8F0D8'), hex('17301F'), hex('0E1A12'), hex('F0C86A')
theme {
    font = 'Lato Black', data = 'Lato', radius = 6,
    text = hex('E9F3E4'), dim = hex('8FAC94'), label = gold, accent = saber, warn = hex('F2B04A'), crit = hex('FF6E5A'),
    bars = { saber, hex('6FC6E8'), gold, hex('A08E78'), hex('F0804A') }, net = { hex('6FC6E8'), saber },
    names = { system = 'FOREST MOON', net = 'SHIELD GENERATOR', io = 'CARBONITE', proc = 'BRIGHT TREE VILLAGE', weather = 'CELEBRATION SKY' },
    title_h = 25, title = function(y, name, note) text(name, PAD, y + 15, 13.5, gold) if note then text(note, W - PAD, y + 15, 10.5, hex('8FAC94'), 'r', false, 'Lato') end rrect(PAD, y + 19, 17, 3.4, 1, hex('B9C2C4')) rect(PAD + 5, y + 19, 1.6, 3.4, bark) rect(PAD + 17, y + 19.6, W - 2 * PAD - 17, 2.2, saber, 0.3) rect(PAD + 17, y + 20.2, W - 2 * PAD - 19, 1, hex('E6FFE8')) end,
    -- süzülen motorun izi
    bar = function(x, y, w, h, pct, c, ghost)
        local cy, ex = y + h / 2 + 1, x + math.max(18, w * pct / 100) for i = 0, w // 11 do rect(x + i * 11 + 5, y + 2 + i * 5 % 4, 1.6, h - 3 - i * 5 % 4, hex('3E5E46')) end if ghost > pct then rect(x, cy - 1, w * ghost / 100, 2, c, 0.35) end grad(x, cy - 1.4, ex - x - 12, 2.8, { { 0, c, 0.1 }, { 1, c } }, true)
        rrect(ex - 18, cy - 2.6, 9, 4.6, 1.4, hex('D9D2C2')) rect(ex - 9, cy - 0.8, 8, 1.4, hex('D9D2C2')) line({ ex - 2, cy - 2.6, ex, cy + 2.4 }, hex('D9D2C2'), 1.4) dot(ex - 13, cy - 4.2, 2, c)
    end,
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, hex('142A3E') }, { 0.7, hex('4E8A72') }, { 1, hex('A8C48A') } }) F.stars(83, 40, 0, 0, W, 90, moon) dot(300, 50, 33, hex('8E9A9E')) F.wedge(300, 50, 33, -0.4, 1.1, hex('24384A')) F.wedge(300, 50, 33, 1.5, 1.9, hex('24384A')) dot(288, 38, 8, hex('6E7A80')) for i = 0, 3 do line({ 270 + i * 2, 54 + i * 6, 316, 54 + i * 6 }, hex('6E7A80'), 0.8) end      -- yarım kalmış istasyon
        local r, t = random(84), second() for l = 0, 2 do for i = 0, 6 do local w_ = 10 + l * 12 local x = (i * 74 + l * 31 + r(0, 20) - t * (l + 1) * 3) % 500 - 40 if l < 2 or i % 2 == 0 then poly({ x, 0, x + w_, 0, x + w_ * 1.4, 202, x - w_ * 0.4, 202 }, ({ hex('5E8E6E'), hex('2E5A40'), bark })[l + 1], l == 0 and 0.55 or l == 1 and 0.85 or 1) for k = 0, l * 2 do oval(x + w_ / 2 + r(-30, 30), r(0, 28), 34, 12, ({ hex('5E8E6E'), hex('2E5A40'), bark })[l + 1], l == 0 and 0.55 or 0.9) end end end end
        for i = 0, 50 do local x = i * 8.6 F.flow({ x, 204, x + r(-3, 3), 192, x + r(-9, 9), r(172, 188) }, bark, 2) end
        at(296, 142, -0.05 + math.sin(t) * 0.02, 1.2, 1.2, function() local c = hex('E3DAC4') rrect(-44, -8, 34, 14, 4, hex('D2BE96')) rect(-12, -3, 52, 3.4, hex('D2BE96')) line({ 36, -9, 44, 9 }, hex('D2BE96'), 3) line({ 38, 8, 50, 8 }, hex('D2BE96'), 2.4) glow(-46, 0, 17, hex('FFB04A'), 0.9) F.blob({ -28, -8, -24, -26, -10, -30, -2, -20, -12, -6 }, hex('94A874')) dot(-2, -31, 6.4, c) line({ -8, -22, 10, -14, 16, -6 }, hex('94A874'), 3.4) line({ -18, -10, -6, 4, -14, 10 }, hex('94A874'), 4) F.blob({ -24, -22, -52, -20 + math.sin(t * 3) * 3, -44, -6, -24, -10 }, hex('B4C690')) end)
        rect(0, 0, 172, 140, bark, 0.5) F.stamp(PAD - 2, 68, { size = 56, c = moon, c2 = saber, c3 = hex('DCE9D8'), sub = 'Lato' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, forest }, { 1, hex('0A140E') } }) end,
    overlay = function(h) local t, r = second(), random(86) for i = 1, 9 do local k = (t + i * 3) % 12 / 12 if i % 3 == 0 then local x, y = r(40, W - 40), h - r(40, 130) for q = 0, 7 do local a = q * math.pi / 4 dot(x + math.cos(a) * k * 20, y + math.sin(a) * k * 20, 1.1, ({ gold, saber, hex('6FC6E8') })[i // 3], (1 - k) * 0.6) end end end end,
}
