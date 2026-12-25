-- Batman Begins (2005): pas rengi sis, yarasa sürüsü, buz üstünde kılıç, raylı tren, mavi çiçek
local _ENV = F.env()
local rust, blk = 'D88A3E', '120D09'
local function bat(x, y, s, c, f) at(x, y, 0, s, s, function() poly({ 0, -2, 3, -6, 4, -2, 12, -6 - f, 22, 1 - f, 15, 0, 11, 4, 6, 1, 0, 7, -6, 1, -11, 4, -15, 0, -22, 1 - f, -12, -6 - f, -4, -2, -3, -6 }, c) end) end
theme {
    font = 'Lato Black', data = 'Lato', upper = true, radius = 2,
    text = 'F4E9D8', dim = 'AD9880', label = 'E8A860', accent = 'FFC67A', warn = 'F2A03E', crit = 'F26648',
    bars = { rust, 'A9B8BE', 'E8CE98', '8F8274', 'D85E36' }, net = { 'A9B8BE', rust },
    names = { system = 'Wayne Tower', net = 'Monorail', io = 'The Batcave', proc = 'League of Shadows', weather = 'The Narrows, Fog' }, title_h = 26,
    title = F.icon_title(function(x, y, i) bat(x + 2, y, 0.52, 'E8A860', (second() + i) % 2 * 5) end, 'F4E9D8', { size = 13.5, dx = 30, rule = '7A5230' }),
    bar = F.cells(12, function(x, y, h, c, a, i) bat(x + 5.6, y + 5, 0.26, c, a == 1 and (second() + i) % 2 * 6 or 0) if a < 1 then rect(x - 0.5, y - 1, 12.4, h + 2, '22180F', 0.6) end end, '8E7458', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '4A2A14' }, { 0.6, 'D88A3E' }, { 1, 'F2C27A' } }) glow(304, 92, 150, 'FFE3A8', 0.75) F.city(471, 190, 50, 120, 'A8662E', 'F8D898', 18, 32) F.city(472, 204, 24, 74, '5A3418', 'F8D898', 18, 36) rect(170, 134, 260, 5, '3A2210') for i = 0, 5 do rect(186 + i * 46, 139, 5, 65, '3A2210') end local tx = 200 + second() * 2 % 120 for i = 0, 2 do rrect(tx + i * 34, 119, 32, 14, 3, '221409') for k = 0, 2 do rect(tx + 4 + i * 34 + k * 9, 122, 6, 5, 'FFE3A8') end end
        at(304, 204, 0, 1, 1, function() F.blob({ -52, 10, -44, -46, -20, -78, 0, -84, 20, -78, 44, -46, 52, 10 }, blk) F.blob({ -13, -78, -13, -98, 0, -106, 13, -98, 13, -78 }, blk) poly({ -13, -96, -12, -120, -5, -103 }, blk) poly({ 13, -96, 12, -120, 5, -103 }, blk) for i = -2, 2 do F.flow({ i * 9, -66, i * 16, -30, i * 21, 8 }, '3A2616', 1.4) end end)
        local t, r = second(), random(473) for i = 1, 34 do local a, d = r(0, 6.28) + t * 0.02, r(44, 170) local x, y = 304 + math.cos(a) * d, 84 + math.sin(a) * d * 0.62 if x > 176 or y > 130 then bat(x, y, r(0.24, 0.62), blk, (t + i) % 2 * 6) end end
        F.veil('B8712F', 176, 150, 0.8) F.stamp(PAD - 2, 72, { size = 60, c = 'FBEFD8', c2 = '221409', c3 = 'FBEFD8', upper = true, sub = 'Lato' }) at(40, 186, 0, 1, 1, function() F.flow({ 0, 14, -2, -6, 0, -20 }, '2A3A22', 2.4) for i = 0, 6 do local a = -math.pi + i * math.pi / 6 oval(math.cos(a) * 9, -22 + math.sin(a) * 9, 8, 3.6, '4A78D8', 1, a) end dot(0, -22, 4, '9AB8F8') end)
    end, paper = F.fade('36251A', '16100B'),
}
