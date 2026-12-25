-- Sherlock Jr. (1924): perdeye yürüyen makinist, projektör ışığı, büyüteç, boş koltuklar, motosiklet
local _ENV = F.env()
local ink, lite, sep = '17140F', 'F4ECD8', 'B99E6E'
theme {
    font = 'URW Bookman', data = 'Lato', radius = 2,
    text = lite, dim = 'A89B82', label = 'E3CC98', accent = 'FFE9B4', warn = 'DDA45A', crit = 'E27A5E',
    bars = { 'E3CC98', 'B9C0BA', sep, '877C68', 'CC8254' }, net = { 'B9C0BA', 'E3CC98' },
    names = { system = 'The Projection Booth', net = 'Follow Your Man Closely', io = 'Reel Change', proc = 'The Suspects', weather = 'Outside the Picture House' },
    core = function(i) return 'Reel ' .. i end, title_h = 28,
    title = F.icon_title(function(x, y) ring(x - 1, y - 1, 6, 'E3CC98', 2) line({ x + 3.4, y + 3.4, x + 8, y + 8 }, 'E3CC98', 3) end, lite, { size = 14.5, dx = 25, rule = '6E6248' }),
    -- film şeridi
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y, w, h, '3E3728') if ghost > pct then rect(x, y + 2.6, w * ghost / 100, h - 5.2, c, 0.35) end rect(x, y + 2.6, w * pct / 100, h - 5.2, c) for i = 0, w // 6 do rect(x + i * 6 + 1.4, y + 0.6, 3, 1.4, lite, 0.75) rect(x + i * 6 + 1.4, y + h - 2, 3, 1.4, lite, 0.75) end for i = 1, w // 18 do rect(x + i * 18, y + 2.6, 1, h - 5.2, '3E3728') end end,
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, ink) local t = second() poly({ 60, 168, 60, 176, 196, 140, 196, 16 }, 'FFF4D0', 0.16) rect(188, 8, 224, 142, '2E271C') rect(196, 16, 208, 126, 'D9CCAC') glow(300, 78, 130, 'FFF6DA', 0.6)
        clip(196, 16, 208, 126, function() F.cloud(250, 38, 0.9, 'F6F0DE', 0.9) F.hills(1021, 92, 10, 142, 'B5A680', 1, 40, true) rect(196, 116, 208, 26, '8A7C5E') F.house(368, 118, 46, 36, 'C9BA94', '6E6248', 'F6F0DE') at(258, 120, 0, 0.78, 0.78, function() for _, x in ipairs({ -22, 24 }) do ring(x, -9, 9, ink, 2.6) end line({ -22, -9, -4, -20, 16, -22, 24, -9 }, ink, 3) line({ -10, -9, 12, -9 }, ink, 5) line({ 16, -22, 13, -32 }, ink, 2) for i = 0, 3 do line({ -40 - i * 3, -6 - i * 7, -58 - i * 6, -6 - i * 7 }, ink, 1) end end) end)
        at(316, 158, 0, 1.55, 1.55, function() line({ -3, -20, -11, -9, -14, 0 }, ink, 5) line({ 3, -20, 11, -12, 17, -8 }, ink, 5) F.blob({ -8, -16, -8, -36, 0, -40, 8, -36, 7, -16 }, '3A3327') line({ 7, -34, 17, -27, 24, -30 }, '3A3327', 4) line({ -7, -34, -15, -26, -18, -18 }, '3A3327', 4) dot(1, -45, 5.4, lite) oval(1, -50, 10, 2, ink) rect(-6, -56, 14, 6, ink) rect(-6, -52, 14, 1.6, sep) dot(3, -45, 0.9, ink) end) rect(150, 158, 280, 46, '0C0A07') for i = 0, 8 do rrect(168 + i * 29, 178, 24, 30, 7, '3A2E22') if i % 3 ~= 1 then dot(180 + i * 29, 174, 8, '1E1812') end end
        F.stamp(PAD - 2, 72, { size = 54, c = lite, c2 = 'E3CC98', c3 = 'D5C8AA' }) at(50, 176, 0, 1, 1, function() rect(-20, -10, 34, 24, '5E5440') for i, x in ipairs({ -12, 8 }) do at(x, -20, t * 0.6, 1, 1, function() dot(0, 0, 10, sep) for k = 0, 2 do local a = k * 2.094 dot(math.cos(a) * 5, math.sin(a) * 5, 2.4, ink) end end) end rect(14, -6, 9, 10, sep) glow(24, -1, 15, 'FFF4D0', 1) line({ -8, 14, -14, 27 }, '5E5440', 3) line({ 4, 14, 10, 27 }, '5E5440', 3) end)
    end, paper = F.fade('2B261C', '12100B'),
}
