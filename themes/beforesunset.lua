-- Before Sunset (2004): Paris kitabevi, Seine teknesi, akşam ışığı, dar merdiven, gitar ve vals
local _ENV = F.env()
local gold, seine, green, ink, wine = 'F6C05A', '4E8A8A', '4E6E4A', '2E2620', 'A84A4A'
theme {
    font = 'P052', data = 'Lato', radius = 8,
    text = '3E3226', dim = '938268', label = 'A85A16', accent = 'A83A2E', warn = '96600A', crit = 'BC2E1E',
    bars = { 'E0A03A', seine, wine, 'ACA088', 'D87A42' }, net = { seine, 'E0A03A' },
    names = { system = 'The Bookshop', net = 'Nine Years Later', io = 'A Waltz for a Night', proc = 'Bateau-Mouche', weather = 'Paris, Golden Hour' }, title_h = 28,
    title = function(y, name, note, i) for k = 0, 3 do rect(PAD + k * 4.4, y + 6 - k % 2 * 2, 3.8, 15 + k % 2 * 2, ({ 'E0A03A', seine, wine, green })[(k + i) % 4 + 1]) end text(name, PAD + 26, y + 17, 17.5, 'A85A16', 'l', false, nil, true) if note then text(note, W - PAD, y + 16, 10.5, '938268', 'r', false, 'Lato') end rect(PAD, y + 22, F.INNER, 1.6, 'C9AC7A') end,
    -- raftaki kitap sırtları
    bar = F.cells(4.6, function(x, y, h, c, a, i) local o = (i * 7) % 4 * 0.8 rect(x, y + o, 3.8, h - o, c, a * (a == 1 and 1 - i % 3 * 0.17 or 1)) if a == 1 then rect(x, y + 3 + o, 3.8, 1, 'FFF6E0', 0.8) end end, 'E3D5BA'),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, 'F8D890' }, { 0.6, 'FBB86A' }, { 1, 'F6E0B0' } }) dot(222, 78, 22, 'FFFAE0') glow(222, 78, 110, 'FFF2C0', 0.9) at(330, 126, 0, 1, 1, function() rect(-58, -48, 116, 50, 'D8AE7E') for _, x in ipairs({ -52, 22 }) do rect(x, -92, 30, 46, 'E3BC8E') for k = 0, 1 do rrect(x + 5 + k * 12, -86, 8, 30, 4, 'A87E54') end rect(x - 2, -94, 34, 4, 'C99C6A') end dot(0, -30, 13, 'A87E54') for i = 0, 7 do local a = i * 0.785 line({ 0, -30, math.cos(a) * 12, -30 + math.sin(a) * 12 }, 'E3BC8E', 1.2) end line({ 8, -48, 8, -104 }, 'C99C6A', 2.4) for i = 0, 2 do rrect(-42 + i * 34, -14, 14, 16, 6, '8E6844') end end) F.city(1221, 128, 14, 30, 'D09A66', 'FFF2C0', 15, 26)
        rect(0, 126, W, 10, 'B98A5A') rect(0, 134, W, 70, seine) for i = 0, 17 do rect((i * 47 + second() * 0.6) % 440 - 20, 138 + i * 13 % 62, 30, 1.6, i % 2 == 0 and gold or 'BCDCD0', 0.6) end F.blob({ 380, 134, 384, 104, 392, 80, 412, 74, 430, 84, 430, 134 }, green)
        at(298, 184 + math.sin(second() / 2), 0, 1.1, 1.1, function() F.blob({ -92, -12, -84, 7, 86, 7, 100, -14 }, 'FBF4E2') rect(-88, -4, 182, 3, wine) for i = 0, 8 do line({ -80 + i * 20, -12, -80 + i * 20, -22 }, '6E5E4A', 1.2) end line({ -82, -22, 88, -22 }, '6E5E4A', 1.4) at(-8, -9, 0, 1.25, 1.25, function() F.man(0, 0, 1, '4E4A48', { arm = { 11, -22 } }) F.blob({ -5.6, -36, -5.6, -42, 0, -44, 5.6, -42, 5.6, -36, 0, -39 }, '6E4A2E') F.man(20, 0, 0.94, ink, { dress = true }) dot(20, -34, 4.6, 'F2CBA6') F.blob({ 13, -23, 14, -37, 20, -41, 26, -37, 27, -23, 24, -33, 17, -34 }, 'D8AE5A') end) end)
        F.veil('FBD48A', 186, 148, 0.8) F.stamp(PAD - 2, 72, { size = 62, c = ink, c2 = 'A83A2E', c3 = ink }) at(60, 178, 0, 1, 1, function() poly({ -36, 18, -30, 8, 70, 8, 76, 18 }, 'E0B884', 0) for i = 0, 6 do local h = 20 + i * 5 % 9 rect(-36 + i * 9, 14 - h, 8, h, ({ wine, 'E0A03A', green, 'F6EAD0', '3E5E7A', 'D87A42', seine })[i + 1]) rect(-36 + i * 9, 18 - h, 8, 1.6, 'FFF6E0', 0.8) end at(33, 14, 0.24, 1, 1, function() rect(0, -26, 8, 26, wine) end) rect(-42, 14, 96, 4, '6E4A2E') end)
    end, paper = F.fade('FDF6E6', 'F3E4C6'),
}
