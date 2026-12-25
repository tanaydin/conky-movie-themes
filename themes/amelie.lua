-- Amélie (2001): Montmartre, kırmızı oda, crème brûlée, bahçe cücesi, kiraz, suda sektirilen taş
local _ENV = F.env()
local red, green, gold = 'C8322E', '4E8A4A', 'F2C24A'
theme {
    font = 'Courier 10 Pitch', data = 'Lato', radius = 10,
    text = 'FBEFD0', dim = 'C9A98C', label = 'F6CC62', accent = 'FFDF7A', warn = 'F8AE4A', crit = 'FF8A72',
    bars = { 'F0584A', '8CC46A', gold, 'C09A7A', 'F2904A' }, net = { '8CC46A', 'F0584A' },
    names = { system = 'Café des 2 Moulins', net = 'Phone Booth', io = 'The Tin Box', proc = 'Photo Album', weather = 'Montmartre' }, title_h = 27,
    title = F.icon_title(function(x, y) curve(x - 4, y + 3, x - 3, y - 4, x, y - 7, x + 5, y - 8, '8CC46A', 1.4) curve(x + 4, y + 3, x + 5, y - 3, x + 5, y - 6, x + 5, y - 8, '8CC46A', 1.4) dot(x - 4, y + 4, 4, 'E83A34') dot(x + 5, y + 4, 4, 'E83A34') dot(x - 5, y + 3, 1.1, 'FFFFFF', 0.8) dot(x + 4, y + 3, 1.1, 'FFFFFF', 0.8) end, 'FBEFD0', { size = 16, dx = 25, rule = 'A8482E' }),
    -- su üstünde seken taş
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + h - 1.6, w, 1.4, '7A3A28') if ghost > pct then rect(x, y + h - 1.6, w * ghost / 100, 1.4, c, 0.5) end local l, n = w * pct / 100, 18 for i = 0, l // n - 1 do curve(x + i * n, y + h - 2, x + i * n + 4, y - 3, x + i * n + n - 4, y - 3, x + (i + 1) * n, y + h - 2, c, 1.9) oval(x + (i + 1) * n, y + h - 1, 3.6, 1, c) end local q = l % n / n local X = x + l dot(X, y + h - 2.4 - math.sin(q * math.pi) * 6, 2.8, 'FBEFD0') end,
    clip = true, header_h = 202,
    header = function()
        rect(0, 0, W, 202, '9E2A22') for i = 0, 21 do rect(i * 20, 0, 9, 202, 'AC3228') end rrect(196, 16, 206, 134, 60, '5E3018') clip(202, 22, 194, 122, function() grad(202, 22, 194, 122, { { 0, '3E8E7A' }, { 1, 'F8D86A' } }) F.hills(330, 112, 14, 150, '6E9A4A', 1, 70, true) dot(300, 78, 17, 'FBF3DC') rect(282, 78, 36, 24, 'FBF3DC') oval(300, 62, 5, 10, 'FBF3DC') for _, x in ipairs({ 278, 322 }) do oval(x, 80, 8, 12, 'FBF3DC') rect(x - 8, 82, 16, 20, 'FBF3DC') end for _, x in ipairs({ 291, 300, 309 }) do rrect(x - 3, 88, 6, 14, 3, 'C9A97A') end
            for i, x in ipairs({ 214, 238, 344, 372 }) do F.house(x, 144, 26, 26 + i % 2 * 9, ({ 'F2C878', 'E89A5A', 'F6DDA0', 'DE7E4E' })[i], '4E6E72', '7A3A28') end end) rect(299, 22, 2, 122, '5E3018', 0)
        rect(170, 164, 250, 38, '6E3A1E') rect(170, 162, 250, 5, '9A5A30') at(236, 162, 0, 1, 1, function() oval(0, 0, 25, 5, 'FBF3DC') rrect(-20, -10, 40, 11, 4, 'E9E0CC') oval(0, -10, 20, 4.6, 'C8782A') line({ -9, -11, -2, -9, 4, -12, 11, -9 }, 'F8D86A', 1) line({ 2, -12, 22, -34 }, 'D5DADC', 2.4) end)
        at(372, 163, 0, 1.05, 1.05, function() F.blob({ -12, 0, -13, -16, 0, -22, 13, -16, 12, 0 }, '3E6EA8') dot(0, -25, 7.6, 'F2C29A') F.blob({ -8, -24, -5, -11, 0, -8, 5, -11, 8, -24, 0, -20 }, 'FFFFFF') poly({ -9, -28, 9, -28, 2, -52 }, 'E83A34') dot(0, -24, 1.8, 'E08A6A') end) for i = 0, 2 do dot(300 + i * 11, 158 - i % 2 * 4, 5, 'E83A34') dot(298.6 + i * 11, 156 - i % 2 * 4, 1.3, 'FFFFFF', 0.8) end
        F.veil('8E241E', 200, 202, 0.55) F.stamp(PAD - 2, 72, { size = 56, c = 'FBEFD0', c2 = gold, c3 = 'FBEFD0' })
    end, paper = F.fade('5A2018', '2E120E'),
}
