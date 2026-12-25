-- Spider-Man: Across the Spider-Verse (2023): sulu boya pembe-turkuaz, delikler, baş aşağı şehir
local _ENV = F.env()
local pink, cyan, ink, violet = hex('FF5FA8'), hex('3FD8E8'), hex('1B1030'), hex('8A5CF0')
theme {
    font = 'Lato Black', data = 'Lato', radius = 4,
    text = hex('FFF2FA'), dim = hex('C5A8DC'), label = cyan, accent = hex('FFE14A'), warn = hex('FFB03A'), crit = hex('FF6A5A'),
    bars = { pink, cyan, violet, hex('FFE14A'), hex('FF8A4A') }, net = { cyan, pink },
    names = { system = 'EARTH-65', net = 'THE WEB OF LIFE', io = 'CANON EVENTS', proc = 'SPIDER SOCIETY', weather = 'UPSIDE-DOWN NEW YORK' },
    core = function(i) return 'E-' .. (({ '65', '928', '1610', '42' })[i] or i) end, title_h = 26,
    title = function(y, name, note, i) at(PAD, y + 11, -0.012, 1, 1, function() local w_ = 232 poly({ -8, -9, w_, -11, w_ - 8, 10, -4, 9 }, i % 2 == 0 and cyan or pink) text(name, 2, 6, 14, cyan) text(name, 1, 5, 14, ink) end) if note then text(note, W - PAD, y + 15, 10.5, hex('C5A8DC'), 'r', false, 'Lato') end end,
    -- iki renk kaymış baskı
    bar = function(x, y, w, h, pct, c, ghost)
        rect(x, y + 1, w, h - 2, hex('3A2458')) if ghost > pct then rect(x, y + 1, w * ghost / 100, h - 2, c, 0.35) end local l = w * pct / 100 if l < 1 then return end
        poly({ x, y, x + l - 2, y - 1, x + l + 3, y + h - 3, x, y + h - 3 }, cyan, 0.8) poly({ x + 1, y + 2, x + l + 1, y + 1, x + l + 5, y + h, x + 1, y + h }, pink, 0.8) poly({ x, y + 1, x + l, y, x + l + 3, y + h - 1, x, y + h - 1 }, c)
        clip(x, y, l, h, function() for i = 0, l // 6 do dot(x + i * 6 + 3, y + 8, 1.5, ink, 0.35) end end)
    end,
    clip = true, header_h = 194,
    header = function()
        grad(0, 0, W, 194, { { 0, hex('F78AC0') }, { 0.5, hex('B07AE8') }, { 1, hex('55C8E0') } }) local r = random(23)
        for i = 1, 16 do local x, y = r(0, W), r(0, 194) glow(x, y, r(30, 70), i % 3 == 0 and hex('FFF0B0') or i % 3 == 1 and pink or cyan, 0.45) end for i = 1, 14 do local x = r(0, W) grad(x, 0, r(3, 9), r(60, 190), { { 0, hex('FFFFFF'), 0.4 }, { 1, hex('FFFFFF'), 0 } }) end
        at(0, 0, 0, 1, -1, function() at(0, -52, 0, 1, 1, function() F.city(31, 52, 14, 50, hex('4A2C7A'), hex('FFE14A'), 16, 30) end) end)      -- şehir yukarıdan sarkar
        for i, q in ipairs({ { 352, 146, 26 }, { 306, 168, 13 }, { 398, 96, 12 }, { 236, 178, 9 } }) do oval(q[1], q[2], q[3] + 3, (q[3] + 3) * 0.86, hex('FFFFFF'), 1, i) oval(q[1], q[2], q[3], q[3] * 0.8, hex('0A0614'), 1, i) end      -- portal lekeleri
        line({ 300, 40, 292, 92 }, hex('FFFFFF'), 1.4) at(292, 118, math.pi + 0.12, 1, 1, function() F.man(0, 26, 1.05, hex('FFFFFF')) F.blob({ -6, -14, -6, -24, 6, -24, 6, -14 }, ink) oval(0, -13, 5.6, 7, hex('FFFFFF')) F.blob({ -4.6, -13, -2, -11, -0.8, -15, -4, -17 }, pink) F.blob({ 4.6, -13, 2, -11, 0.8, -15, 4, -17 }, pink) end)
        text(clock(), PAD + 2, 111, 60, cyan) text(clock(), PAD - 5, 107, 60, pink) text(clock(), PAD - 2, 109, 60, hex('FFFFFF')) text(date('%A'), PAD, 135, 19, ink) text(date('%d %B %Y'), PAD, 154, 13.5, ink, 'l', true, 'Lato') text(up() .. ' off canon', PAD, 171, 12, ink, 'l', false, 'Lato')
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('2C1748') }, { 1, hex('150C28') } }) glow(380, h * 0.5, 180, pink, 0.16) glow(20, h * 0.8, 180, cyan, 0.13) for y = 200, h, 9 do for x = W - 90, W, 9 do dot(x + y % 18 / 2, y, (x - W + 90) / 60, violet, 0.3) end end end,
}
