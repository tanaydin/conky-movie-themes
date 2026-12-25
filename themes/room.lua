-- Room (2015): küçük kulübe içi, tavan penceresinden gökyüzü, yumurta kabuğu yılanı, dolap, çocuk çizimleri
local _ENV = F.env()
local sky, yel, red, green, ink = '6EB4DC', 'F8C84A', 'E05A44', '7EB07A', '3A3230'
theme {
    font = 'Quicksand', data = 'Quicksand', radius = 6,
    text = '443A36', dim = '94877E', label = '3A82AC', accent = 'C8422E', warn = 'A06400', crit = 'C62C1E',
    bars = { '4E9ECC', red, 'E0A82A', green, 'B884B0' }, net = { green, red },
    names = { system = 'Good Morning, Lamp', net = 'Outer Space', io = 'Wardrobe', proc = 'Good Morning, Everything', weather = 'Skylight' }, title_h = 27,
    -- pastel boya karalaması gibi alt çizgi
    title = function(y, name, note, i) local c = ({ '4E9ECC', red, 'E0A82A', green, 'B884B0' })[(i - 1) % 5 + 1] text(name, PAD, y + 16, 16.5, '3A82AC', 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, '94877E', 'r') end local r, p = random(i + 1240), {} for k = 0, 38 do p[#p + 1] = PAD + k * 10 p[#p + 1] = y + 23 + (k % 2 == 0 and -1.4 or 1.4) + r(-0.6, 0.6) end line(p, c, 1.8) end,
    -- yumurta kabuğu yılanı
    bar = F.cells(8, function(x, y, h, c, a, i) local o = i % 2 * 1.4 - 0.7 F.wedge(x + 3.6, y + 7 + o, 4.6, math.pi, 2 * math.pi, c, a) if a == 1 then line({ x + 0.6, y + 7 + o, x + 2.4, y + 5.4 + o, x + 4, y + 7 + o, x + 5.6, y + 5.4 + o, x + 7, y + 7 + o }, 'FFFDF6', 0.9) end end, 'DDD3C8'),
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, 'DCCFBE') for i = 0, 16 do rect(i * 25, 0, 1, 156, 'CDBEAB') end rect(0, 156, W, 48, 'A88468') for i = 0, 5 do rect(0, 164 + i * 8, W, 1, '967458') end poly({ 236, 0, 352, 0, 336, 52, 252, 52 }, 'F6F0E4') clip(258, 4, 72, 44, function() grad(258, 4, 72, 44, { { 0, '4E9ECC' }, { 1, 'BCE3F4' } }) F.cloud(276 + second() * 0.7, 30, 0.55, 'FFFFFF', 0.95) end) F.frame(258, 4, 72, 44, 0, 'FFFFFF', 3) rect(293, 4, 2.4, 44, 'FFFFFF') poly({ 258, 50, 330, 50, 384, 192, 236, 192 }, 'FFF9DC', 0.3)
        rect(180, 66, 50, 100, '8E6A4E') rect(183, 69, 21, 94, 'A47E5E') rect(206, 69, 21, 94, 'A47E5E') for i = 0, 9 do rect(184, 74 + i * 9, 19, 1.4, '7E5C42') rect(207, 74 + i * 9, 19, 1.4, '7E5C42') end dot(201, 118, 1.6, yel) dot(209, 118, 1.6, yel) rect(362, 128, 58, 42, 'FFFFFF') rect(362, 124, 58, 7, 'E3E0DA') for i = 0, 1 do ring(377 + i * 26, 124, 6, ink, 1.6) rect(368 + i * 26, 138, 20, 26, 'E9E6E0') end
        local C = { 'F6E08A', 'F6B8A8', 'BCE0EE', 'CDE6BE' } for i, q in ipairs({ { 246, 78 }, { 340, 74 }, { 372, 88 }, { 398, 66 } }) do at(q[1], q[2], (i - 2.5) * 0.07, 1, 1, function() rect(-12, -10, 24, 21, C[i]) if i == 1 then dot(0, 0, 4, 'F08A2E') for k = 0, 7 do local a = k * 0.785 line({ math.cos(a) * 5, math.sin(a) * 5, math.cos(a) * 8, math.sin(a) * 8 }, 'F08A2E', 1) end elseif i == 2 then F.star(0, 0, 7, 'FFFFFF', 1) elseif i == 3 then oval(0, 1, 7, 5, '3A82AC') dot(-4, 0, 1, 'FFFFFF') poly({ 6, 1, 11, -4, 11, 6 }, '3A82AC') else F.flow({ -7, 5, -2, -5, 3, 4, 8, -4 }, green, 2) end end) end
        rrect(236, 160, 134, 30, 10, 'C85A4A') rrect(242, 164, 122, 22, 8, 'E0857A') at(292, 178, 0, 1.35, 1.35, function() F.blob({ -13, 4, -11, -22, 0, -28, 11, -22, 13, 4 }, '6E8AA8') dot(0, -34, 6, 'F2CDAA') F.blob({ -7, -32, -7, -42, 0, -45, 7, -41, 7, -32, 3, -39, -4, -38 }, 'A87444') end) at(322, 180, 0, 1.2, 1.2, function() F.blob({ -10, 4, -9, -15, 0, -20, 9, -15, 10, 4 }, yel) dot(0, -26, 5.6, 'F6D6B4') F.blob({ -7, -12, -8, -30, 0, -35, 8, -30, 7, -12, 5, -25, 3, -30, -4, -30, -5, -22 }, '7A4E30') line({ 8, -13, 15, -28 }, yel, 3) end)
        F.stamp(PAD - 2, 72, { size = 58, c = ink, c2 = 'C8422E', c3 = '443A36' }) for i = 0, 10 do local x, y = 34 + i * 11.4, 178 + math.sin(i * 0.8 + second() * 0.3) * 7 oval(x, y, 7.4, 6, i % 2 == 0 and 'FFF8EA' or 'F2DEC4') end dot(32, 176, 1.4, ink) F.flow({ 26, 178, 18, 180, 14, 177 }, red, 1.4)
    end, paper = F.fade('FCF9F2', 'EFE7DC'),
}
