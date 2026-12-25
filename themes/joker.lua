-- Joker (2019): uzun merdiven, kırmızı takım, sahne ışığı; yeşil saç, iskambil
local _ENV = F.env()
local red, teal, mustard, green, bone = hex('B8322E'), hex('2F6E74'), hex('E0A83A'), hex('4E9A5E'), hex('F3EADC')
theme {
    font = 'League Spartan', data = 'Lato', radius = 4,
    text = bone, dim = hex('9DB0AC'), label = mustard, accent = hex('FF8A6A'), warn = hex('F2A43A'), crit = hex('FF6656'),
    bars = { red, green, mustard, hex('8FA6AE'), hex('F07A42') }, net = { green, red },
    names = { system = 'Put on a Happy Face', net = 'Live on the Late Show', io = 'The Joke Notebook', proc = 'Subway Line', weather = 'Gotham, 1981' },
    title_h = 27, title = function(y, name, note, i) text(name, PAD + 1.5, y + 17.5, 16.5, i % 2 == 1 and red or teal, 'l', true) text(name, PAD, y + 16, 16.5, bone, 'l', true) if note then text(note, W - PAD, y + 15, 10.5, hex('9DB0AC'), 'r', false, 'Lato') end F.flow({ PAD, y + 22, PAD + 60, y + 24, PAD + 160, y + 21, PAD + 280, y + 24, W - PAD, y + 20 }, red, 2) end,
    mark = function(i, x, y, c) text(({ '♠', '♥', '♣', '♦' })[(i - 1) % 4 + 1], x + 5, y, 12, i % 2 == 0 and hex('F0564A') or bone, 'c', false, 'DejaVu Sans') return 18 end,
    -- iskambil destesi
    bar = F.cells(11, function(x, y, h, c, a, i) rrect(x, y - 0.4, 9, h + 0.8, 1.5, c, a) if a == 1 then rrect(x + 1.2, y + 0.8, 6.6, h - 1.6, 1, bone) text(({ '♠', '♥', '♣', '♦' })[i % 4 + 1], x + 4.5, y + 8.4, 7.6, c, 'c', false, 'DejaVu Sans') end end, hex('2E4A4C'), 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, hex('5E8A8A') }, { 1, hex('D9C08A') } }) poly({ 160, 0, 236, 0, 206, 204, 160, 204 }, hex('6A4A3E')) poly({ 420, 0, 356, 0, 398, 204, 420, 204 }, hex('54403A')) for i = 0, 4 do rect(178, 10 + i * 38, 18, 22, i == 2 and hex('F6DC9A') or hex('2E2624')) rect(396, 10 + i * 38, 16, 22, i == 1 and hex('F6DC9A') or hex('2E2624')) end
        for i = 0, 19 do local k = i / 19 local y, x1, x2 = 204 - k * 164, 206 + k * 40, 398 - k * 46 rect(x1, y - 8.6, x2 - x1, 5, i % 2 == 0 and hex('B9B2A2') or hex('A8A192')) rect(x1, y - 3.8, x2 - x1, 4, hex('6E6A60')) end line({ 212, 176, 246, 24 }, hex('2A2826'), 3) line({ 392, 176, 352, 24 }, hex('2A2826'), 3) glow(302, 60, 120, hex('FFF0C0'), 0.5)
        at(304, 160, 0, 1.36, 1.36, function() local s = second() % 2 == 0 and 1 or -1 at(0, 0, 0, s, 1, function()      -- merdivende dans eden siluet
            line({ -2, -26, -9, -12, -4, 2 }, red, 6) line({ 3, -26, 13, -18, 21, -26 }, red, 6) line({ -5, 3, 1, 3 }, hex('2A1A14'), 3) line({ 20, -28, 26, -25 }, hex('2A1A14'), 3) F.blob({ -7, -24, -9, -44, 0, -52, 9, -46, 8, -24 }, red) F.blob({ -1, -30, -2, -48, 3, -48, 3, -30 }, mustard) line({ -7, -46, -20, -54, -25, -68 }, red, 4.6) line({ 7, -46, 21, -48, 30, -60 }, red, 4.6) dot(-25.4, -70, 2.4, bone) dot(31, -62, 2.4, bone) oval(1, -58, 5, 6.2, bone) F.blob({ -5, -58, -6, -66, 2, -69, 8, -63, 6, -57, 3, -63 }, green) end) end)
        F.stamp(PAD - 2, 74, { size = 60, c = bone, c2 = red, c3 = hex('2A2826'), day = 19 }) for i, q in ipairs({ { 34, -0.2, '♥' }, { 66, 0.05, '♠' }, { 98, 0.28, 'J' } }) do at(q[1], 176, q[2], 1, 1, function() rrect(-13, -18, 26, 38, 3, bone) F.frame(-13, -18, 26, 38, 3, hex('8E8A80'), 0.8) text(q[3], 0, 8, 20, i == 2 and hex('2A2826') or red, 'c', true, 'DejaVu Sans') end) end
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('1E3A3E') }, { 1, hex('101E22') } }) end,
}
