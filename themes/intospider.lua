-- Spider-Man: Into the Spider-Verse (2018): çizgi roman panelleri, sprey boya, gece atlayışı
local _ENV = F.env()
local red, black, cyan, yellow = hex('F0283C'), hex('0D0B14'), hex('2FC4F0'), hex('FFD92E')
theme {
    font = 'League Spartan', data = 'Lato', upper = true, radius = 0,
    text = hex('F8F4FF'), dim = hex('A79FC0'), label = yellow, accent = hex('FF6A78'), warn = hex('FFA52E'), crit = hex('FF5548'),
    bars = { red, cyan, yellow, hex('9A5CE8'), hex('FF7A2E') }, net = { cyan, red },
    names = { system = 'Leap of Faith', net = 'What’s Up, Danger', io = 'Collider Core', proc = 'Anyone Can Wear It', weather = 'Brooklyn Night' },
    title_h = 27, title = function(y, name, note, i) local w_ = text(name, PAD, y + 17, 15.5, black, 'l', true) poly({ PAD - 8, y + 3, PAD + w_ + 10, y + 1, PAD + w_ + 5, y + 22, PAD - 5, y + 23 }, i % 2 == 1 and yellow or hex('FFFFFF')) text(name, PAD + 1.2, y + 18, 15.5, i % 2 == 1 and red or cyan, 'l', true) text(name, PAD, y + 17, 15.5, black, 'l', true) if note then text(note, W - PAD, y + 16, 9.5, hex('A79FC0'), 'r', false, 'Lato') end end,
    -- Ben-Day noktaları
    bar = F.cells(6, function(x, y, h, c, a, i, k) if a == 1 then rect(x, y, 6.2, h, c) dot(x + 3, y + 3, 1.2 + k, black, 0.35) dot(x + 6, y + 8, 1.2 + k, black, 0.35) elseif a == 0.4 then rect(x, y, 6.2, h, c, 0.35) else dot(x + 3, y + 3, 1.2, c) dot(x + 6, y + 8, 1.2, c) end end, hex('4A4064'), 0.98),
    clip = true, header_h = 200,
    header = function()
        rect(0, 0, W, 200, hex('F8F4FF')) local mid = function(p, fn) within(p, fn) for i = 1, #p, 2 do local j = i % #p + 2 line({ p[i], p[i + 1], p[j] or p[1], p[j + 1] or p[2] }, black, 3) end end
        mid({ 6, 6, 206, 6, 182, 194, 6, 194 }, function() rect(0, 0, 220, 200, red) for i = 0, 17 do for k = 0, 15 do dot(i * 13 + k % 2 * 6.5, k * 13, 0.6 + k * 0.3, black, 0.28) end end end)
        mid({ 214, 6, 414, 6, 414, 194, 190, 194 }, function() grad(190, 0, 230, 200, { { 0, hex('1A1458') }, { 1, hex('B03A9A') } }) at(190, 0, 0, 0.6, 1, function() F.city(61, 200, 40, 120, hex('140F30'), yellow, 24, 44) end)
            for i = 0, 9 do local a = -2.6 + i * 0.32 line({ 300, 92, 300 + math.cos(a) * 200, 92 + math.sin(a) * 200 }, cyan, 1, 0.5) end
            at(302, 96, 2.7, 1.25, 1.25, function() local c = black      -- baş aşağı atlayan siluet
                for _, o in ipairs({ { 1.6, 0, cyan }, { -1.6, 0, red }, { 0, 0, c } }) do at(o[1], o[2], 0, 1, 1, function() F.blob({ -8, 2, -9, -18, 0, -23, 9, -18, 8, 2 }, o[3]) oval(0, -31, 7, 8.6, o[3]) line({ -7, -16, -24, -22, -34, -10 }, o[3], 5) line({ 7, -16, 24, -10, 32, -26 }, o[3], 5) line({ -4, 0, -14, 16, -6, 32 }, o[3], 6) line({ 4, 0, 16, 14, 28, 24 }, o[3], 6) end) end
                F.blob({ -5.6, -31, -1.4, -28, -1.6, -33, -5, -36 }, hex('FFFFFF')) F.blob({ 5.6, -31, 1.4, -28, 1.6, -33, 5, -36 }, hex('FFFFFF')) for i = -1, 1 do line({ 0, -14, i * 6, -4 }, red, 1.4) line({ 0, -12, i * 6, -20 }, red, 1.4) end end) end)
        F.otext(clock(), PAD - 4, 74, 54, hex('FFFFFF'), black, 3.4, 'l', true) rect(PAD - 6, 88, 128, 24, yellow) F.frame(PAD - 6, 88, 128, 24, 0, black, 2) text(date('%A'):upper(), PAD + 1, 106, 17, black, 'l', true) text(date('%d %B %Y'):upper(), PAD - 4, 133, 13.5, hex('FFFFFF'), 'l', true) text(up():upper(), PAD - 4, 151, 12.5, hex('FFFFFF'), 'l', true)
    end,
    paper = function(h) rect(0, 0, W, h, black) for y = 206, h, 10 do for x = 0, W, 10 do local k = (x / W + (y - 200) / h) / 2 dot(x + y % 20 / 2, y, 2.6 * k, hex('4A2A8A'), 0.45) end end end,
}
