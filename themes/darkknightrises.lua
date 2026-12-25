-- The Dark Knight Rises (2012): kuyunun dibinden gökyüzü, tırmanan siluet, çatlayan buz
local _ENV = F.env()
local bone, fire, stone, dark = hex('E6E2DA'), hex('F07A2A'), hex('5E5A55'), hex('0F0F11')
theme {
    font = 'Liberation Sans Narrow', data = 'Lato', upper = true, radius = 2,
    text = bone, dim = hex('9A958D'), label = hex('CFC8BC'), accent = hex('FFA35A'), warn = fire, crit = hex('FF5A44'),
    bars = { hex('C9C4BA'), fire, hex('8FA6B4'), hex('8A8078'), hex('FF6A3A') }, net = { hex('8FA6B4'), fire },
    names = { system = 'The Pit', net = 'Clean Slate', io = 'Reactor Core', proc = 'Gotham’s Reckoning', weather = 'A Storm Is Coming' },
    title_h = 26, title = function(y, name, note) text(name, PAD, y + 16, 16.5, bone, 'l', true) if note then text(note, W - PAD, y + 15, 9.5, hex('9A958D'), 'r', false, 'Lato') end line({ PAD, y + 21, PAD + 90, y + 21, PAD + 97, y + 18, PAD + 103, y + 24, PAD + 110, y + 21, W - PAD, y + 21 }, fire, 1.2) end,
    -- ip ve tırmanış düğümleri
    bar = function(x, y, w, h, pct, c, ghost)
        local cy = y + h / 2 for i = 0, w // 5 do line({ x + i * 5, cy + 1.6, x + i * 5 + 3.4, cy - 1.6 }, hex('4A4744'), 1.4) end if ghost > pct then for i = 0, w * ghost / 100 // 5 do line({ x + i * 5, cy + 1.6, x + i * 5 + 3.4, cy - 1.6 }, c, 1.6, 0.4) end end
        local l = w * pct / 100 if l > 3 then rect(x, cy - 2.4, l, 4.8, c) for i = 0, l // 5 do line({ x + i * 5, cy + 2.4, x + i * 5 + 3, cy - 2.4 }, dark, 0.9, 0.65) end rrect(x + l - 4, cy - 5, 5, 10, 1.6, c) end
    end,
    clip = true, header_h = 200,
    header = function()
        rect(0, 0, W, 200, hex('1A1918')) local cx, cy = 296, 70      -- kuyu halkaları, yukarıda gökyüzü
        for i = 9, 0, -1 do local k = i / 9 oval(cx - k * 10, cy + k * 34, 46 + k * 175, 34 + k * 128, ({ hex('2A2826'), hex('34312E') })[i % 2 + 1]) end for i = 0, 27 do local a = i * math.pi / 14 line({ cx + math.cos(a) * 46, cy + math.sin(a) * 34, cx - 10 + math.cos(a) * 230, cy + 34 + math.sin(a) * 170 }, hex('141312'), 1, 0.8) end
        oval(cx, cy, 46, 34, hex('EAF4FA')) glow(cx, cy, 120, hex('CFE4F0'), 0.5) oval(cx, cy, 44, 32, hex('BBDDEE')) oval(cx - 10, cy + 6, 20, 6, hex('FFFFFF'), 0.9) for i, q in ipairs({ { 276, 58, 1 }, { 300, 50, 0.8 }, { 312, 70, 0.7 }, { 288, 78, 0.6 } }) do local f = second() % 2 * 1.6 at(q[1], q[2], 0, q[3], q[3], function() poly({ 0, 2, -9, -4 - f, -5, 1, 0, 5, 5, 1, 9, -4 - f }, dark) end) end
        poly({ 352, 118, 392, 110, 396, 118, 356, 127 }, hex('6A655E')) F.flow({ 330, 90, 336, 126, 344, 168, 340, 200 }, hex('8A7A5E'), 2.2) at(341, 150, 0.12, 1.05, 1.05, function() local c = hex('050506') F.blob({ -7, 10, -8, -12, 0, -17, 8, -12, 7, 10 }, c) dot(0, -22, 4.6, c) line({ 5, -11, 16, -30 }, c, 3.4) line({ -5, -11, -12, -26 }, c, 3.4) line({ -3, 8, -13, 22, -8, 36 }, c, 4) line({ 3, 8, 10, 24, 4, 38 }, c, 4) end)
        F.stamp(PAD - 2, 76, { size = 66, c = bone, c2 = fire, c3 = hex('CFC8BC'), upper = true, day = 21, tail = ', and rising' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('232120') }, { 1, hex('0E0E10') } }) local r = random(17) for i = 0, 5 do local x, y = r(0, W), r(200, h) local p = { x, y } for k = 1, 7 do x, y = x + r(-26, 26), y + r(8, 26) p[#p + 1], p[#p + 2] = x, y end line(p, hex('8FA6B4'), 0.8, 0.14) end end,
}
