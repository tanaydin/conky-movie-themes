-- The Iron Giant (1999): ormandan yükselen dev robot, avucundaki çocuk, kasaba ışıkları, hurda, yıldızlı gece
local _ENV = F.env()
local steel, glowc, org, night, pine = '8EA6B4', 'FFF2A8', 'F0803A', '1E3252', '1E4238'
theme {
    font = 'League Spartan', data = 'Lato', radius = 7,
    text = 'F0F4EE', dim = '94AABC', label = 'FFD98A', accent = 'FFF2A8', warn = 'FFAE4A', crit = 'FF7058',
    bars = { steel, org, '7EC08A', '7A8EA2', 'F6D05A' }, net = { '7EC08A', org },
    names = { system = 'Rockwell, Maine', net = 'Radio Beacon', io = 'McCoppin Scrap', proc = 'Souls Don’t Die', weather = 'Autumn, 1957' }, title_h = 27,
    title = F.icon_title(function(x, y) F.blob({ x - 7, y + 7, x - 8, y - 4, x, y - 9, x + 8, y - 4, x + 7, y + 7 }, steel) rect(x - 1, y - 11, 2, 5, steel) dot(x - 3, y - 1, 2, glowc) dot(x + 3, y - 1, 2, glowc) rect(x - 5, y + 4, 10, 1.6, night) end, 'F0F4EE', { size = 16, dx = 25, rule = '4E6A86' }),
    -- perçinli çelik plakalar
    bar = F.cells(12, function(x, y, h, c, a) rrect(x, y + 0.6, 11, h - 1.2, 1.6, c, a) if a == 1 then for _, q in ipairs({ { 2, 2.6 }, { 9, 2.6 }, { 2, 8.6 }, { 9, 8.6 } }) do dot(x + q[1], y + q[2], 0.9, night) end end end, '2E4664', 0.99),
    clip = true, header_h = 206,
    header = function()
        grad(0, 0, W, 206, { { 0, '12203E' }, { 0.7, '3E6A8E' }, { 1, 'F0A86A' } }) F.stars(1231, 50, 0, 0, W, 110, 'FFFFFF') local t = second() if t % 15 < 2 then line({ 196, 16, 236, 34 }, 'FFFFFF', 1.8) end dot(396, 32, 12, 'FFF6D8') glow(396, 32, 44, 'FFF6D8', 0.7) F.hills(1232, 134, 12, 206, '2A4A5E', 1, 42) for i = 0, 11 do F.pine(172 + i * 24, 180 - i % 3 * 6, 1.15, '24485A') end
        at(304, 206, 0, 1.02, 1.02, function() local d = '5E7686' rrect(-52, -96, 104, 74, 16, steel) rrect(-52, -96, 104, 20, 10, 'B4C6D0') for i = 0, 3 do rect(-28 + i * 16, -66, 8, 26, d) end dot(-56, -84, 17, d) dot(56, -84, 17, d) line({ -62, -80, -72, -48, -62, -16 }, steel, 15) line({ 60, -80, 80, -62, 72, -36 }, steel, 15) for k = 0, 3 do line({ 58 + k * 8, -30, 56 + k * 9, -42 }, d, 5) end rrect(54, -34, 36, 11, 5, d) rrect(-9, -110, 18, 16, 3, d) F.blob({ -30, -108, -34, -134, -26, -156, 0, -168, 26, -156, 34, -134, 30, -108 }, steel) F.blob({ -26, -138, -20, -158, 0, -167, 20, -158, 26, -138, 0, -146 }, 'B4C6D0') rect(-2, -184, 4, 20, d) poly({ -2, -184, 2, -184, 5, -168, -5, -168 }, d) for _, x in ipairs({ -13, 13 }) do dot(x, -132, 9, night) dot(x, -132, t % 11 == 0 and 2 or 7, glowc) glow(x, -132, 26, glowc, 0.8) end rrect(-24, -118, 48, 10, 4, d) for i = 0, 5 do rect(-21 + i * 7.6, -117, 1.4, 8, night) end for _, q in ipairs({ { -44, -88 }, { 44, -88 }, { -44, -30 }, { 44, -30 } }) do dot(q[1], q[2], 2.4, d) end at(74, -34, 0, 1, 1, function() F.man(0, 0, 0.72, org, { arm = { -10, -34 } }) dot(0, -28, 4, 'F6CFA8') F.wedge(0, -29, 4.4, math.pi, 2 * math.pi, '6E3E22') end) end)
        for i = 0, 13 do F.pine(174 + i * 20, 214 + i % 2 * 5, 0.95, pine) end F.veil('16264A', 190, 206, 0.45) F.stamp(PAD - 2, 72, { size = 60, c = 'FFFFFF', c2 = 'FFD98A', c3 = 'E3EEF2' }) for i, q in ipairs({ { 38, 194, 24, 17, 'D8705A' }, { 72, 196, 22, 15, 'E3D3AE' }, { 104, 192, 26, 19, '6E9AAE' } }) do F.house(q[1], q[2], q[3], q[4], q[5], night, glowc) end rect(0, 192, 176, 14, pine)
    end, paper = F.fade('20344E', '0D1626'),
}
