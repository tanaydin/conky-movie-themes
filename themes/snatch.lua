-- Snatch (2000): dev elmas, boks eldivenleri, karavan, köpek, çizgi film patlamaları
local _ENV = F.env()
local ice, red, yel = '9ADCF2', 'E8402E', 'F8CE3A'
local function gem(x, y, s, a) at(x, y, 0, s, s, function() poly({ -20, -8, -11, -18, 11, -18, 20, -8, 0, 18 }, ice, a) poly({ -20, -8, -8, -8, 0, 18 }, '6EC0E0', a) poly({ -8, -8, -11, -18, 0, -18 }, 'FFFFFF', a) poly({ 8, -8, 20, -8, 0, 18 }, '4AA4CC', a) poly({ 0, -18, 11, -18, 8, -8 }, 'D8F4FC', a) line({ -20, -8, 20, -8 }, 'FFFFFF', 0.9) end) end
theme {
    font = 'Ubuntu', data = 'Liberation Sans Narrow', upper = true, radius = 3,
    text = 'F6EFE4', dim = 'AE9F92', label = yel, accent = 'AEE8FA', warn = 'F8A83C', crit = 'FF6A52',
    bars = { red, ice, yel, '9A8E88', 'F0843A' }, net = { ice, red },
    names = { system = 'Turkish’s Arcade', net = 'Hatton Garden', io = 'The Briefcase', proc = 'Unlicensed Boxing', weather = 'D’ya Like Dags?' }, title_h = 27,
    title = function(y, name, note, i) local w_ = #name * 9.6 + 20 poly({ PAD - 6, y + 2, PAD + w_, y, PAD + w_ - 5, y + 21, PAD - 2, y + 20 }, ({ red, '3E8EB0', 'D89A1E' })[i % 3 + 1]) text(name, PAD + 4, y + 16, 14, 'FFFFFF', 'l', true) if note then text(note, W - PAD, y + 15, 11, 'AE9F92', 'r', false, 'Liberation Sans Narrow') end end,
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + h / 2 - 1, w, 2, '4E423C') if ghost > pct then rect(x, y + h / 2 - 1, w * ghost / 100, 2, c, 0.5) end local l = math.max(9, w * pct / 100) poly({ x, y + h / 2 - 0.6, x + l - 6, y + 1.4, x + l - 6, y + h - 1.4, x, y + h / 2 + 0.6 }, c) gem(x + l, y + h / 2 + 0.6, 0.38) end,
    clip = true, header_h = 202,
    header = function()
        rect(0, 0, W, 202, '3A2A24') for i = 0, 23 do F.wedge(304, 90, 320, i * math.pi / 12, (i + 0.5) * math.pi / 12, i % 2 == 0 and '5E3A2A' or '4E3228') end glow(304, 84, 120, 'FFFFFF', 0.45)
        rect(0, 166, W, 36, '2A3A2E') at(226, 168, 0, 1, 1, function() rrect(-40, -42, 72, 36, 9, 'EDE6D2') rect(-40, -22, 72, 6, '3E8EB0') rrect(-30, -36, 20, 12, 3, '7EA6B8') rect(6, -36, 14, 28, 'C9BFA6') dot(-12, -4, 7, '1C1614') line({ 32, -8, 46, -6 }, '1C1614', 3) end)
        local k = math.sin(second() * 1.2) * 4 gem(304, 82, 2.5) for i, q in ipairs({ { 262, 44 }, { 350, 54 }, { 330, 128 } }) do F.star(q[1], q[2], 7 + (second() + i) % 3 * 2, 'FFFFFF', 1, 4, 0.22) end
        for s = -1, 1, 2 do at(304 + s * (76 - k), 108, s * 0.2, -s * 1.2, 1.2, function() F.blob({ -13, -15, 6, -19, 18, -8, 16, 9, 2, 14, -14, 10 }, red) F.blob({ -6, -14, 6, -8, 4, 0, -8, 0 }, 'C22E20') rrect(-24, -10, 13, 20, 3, 'F6EFE4') rect(-23, -4, 11, 2, red) end) end
        at(376, 184, 0, 1, 1, function() local c = 'E8DCC8' F.blob({ -20, -7, -19, -20, 6, -21, 15, -15, 13, -6, -8, -7 }, c) dot(17, -22, 8, c) poly({ 11, -27, 13, -36, 18, -29 }, '8E6A4A') poly({ 19, -29, 24, -36, 25, -25 }, '8E6A4A') rrect(21, -23, 10, 7, 3, c) dot(30.5, -21, 1.7, '1C1614') dot(19, -24, 1.3, '1C1614') for _, x in ipairs({ -17, -11, 7, 12 }) do line({ x, -10, x, 3 }, c, 3.4) end line({ -20, -18, -28, -26 }, c, 2.6) rect(10, -17, 3, 7, red) end)
        F.stamp(PAD - 2, 72, { size = 58, c = 'FFFFFF', c2 = yel, c3 = 'F6EFE4', upper = true }) at(66, 170, -0.05, 1, 1, function() F.star(0, 0, 32, yel, 1, 11, 0.7) F.star(0, 0, 24, red, 1, 11, 0.7) text('BAM!', 0, 6, 15, 'FFFFFF', 'c', true) end)
    end, paper = F.fade('32261F', '181210'),
}
