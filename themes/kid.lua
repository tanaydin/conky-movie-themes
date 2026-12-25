-- The Kid (1921): tuğla köşe başında serseri ve çocuk, kırık cam, gözleme, sessiz film kartı
local _ENV = F.env()
local ink, cream = '1C1A17', 'EFE6CF'
theme {
    font = 'C059', data = 'Lato', radius = 0,
    text = 'EFE8D6', dim = 'A39A86', label = 'D9CDAC', accent = 'FFEFC2', warn = 'DCA65A', crit = 'E2745C',
    bars = { 'E3D8B8', 'A8ACA8', 'C8A878', '87806F', 'CC7A56' }, net = { 'A8ACA8', 'C8A878' },
    names = { system = 'Six Reels of Joy', net = 'Glazier’s Round', io = 'The Attic Room', proc = 'A Smile and a Tear', weather = 'Dreamland' }, title_h = 28,
    title = function(y, name, note) F.frame(PAD - 6, y + 1, F.INNER + 12, 22, 0, 'D9CDAC', 1.4) F.frame(PAD - 3.4, y + 3.6, F.INNER + 6.8, 16.8, 0, 'D9CDAC', 0.6) text(name, PAD + 4, y + 16.4, 14.5, 'EFE8D6', 'l', true, nil, true) if note then text(note, W - PAD - 4, y + 16, 10.5, 'A39A86', 'r', false, 'Lato') end end,
    -- pencere camları, dolanlar sağlam, boşlar kırık
    bar = F.cells(12, function(x, y, h, c, a, i) if a == 1 then rect(x, y + 0.4, 10.4, h - 0.8, c) line({ x + 2, y + 6, x + 6, y + 2 }, 'FFFFFF', 1.2, 0.8) else F.frame(x + 0.5, y + 0.9, 9.4, h - 1.8, 0, c, 0.9, a) line({ x + 1, y + 2 + i % 3, x + 5, y + 6, x + 9, y + 2 }, c, 0.7, a) end end, '6A6354', 0.95),
    clip = true, header_h = 202,
    header = function()
        rect(0, 0, W, 202, 'B8AF9A') for j = 0, 16 do for i = 0, 8 do rect(262 + i * 24 - j % 2 * 12, j * 10, 22.6, 8.6, (i + j * 3) % 5 < 2 and '8E8472' or '9A907D') end end rect(0, 0, 250, 170, 'CFC7B2') rect(184, 40, 50, 92, '4A453A') for a = 0, 1 do for b = 0, 2 do rect(188 + a * 22, 44 + b * 29, 20, 27, 'A8ACA8') end end poly({ 198, 58, 206, 48, 208, 60, 218, 62, 208, 68, 206, 78, 200, 68, 190, 66 }, '1C1A17') rect(180, 132, 58, 5, '6A6354') rect(0, 170, W, 32, '7E7564') rect(0, 168, W, 3, '5A5344') rect(250, 0, 6, 170, 'A89F8A')
        at(338, 190, 0, 1.75, 1.75, function() line({ -3, -20, -6, -8, -5, 0 }, '3A362E', 6.4) line({ 4, -20, 6, -8, 7, 0 }, '3A362E', 6.4) oval(-8, 1, 6.4, 2.4, ink) oval(10, 1, 6.4, 2.4, ink) F.blob({ -8, -18, -8, -38, 0, -41, 8, -38, 8, -18, 0, -15 }, ink) line({ -7, -36, -15, -26, -14, -19 }, ink, 4) line({ 7, -36, 13, -28, 16, -20 }, ink, 4) curve(16, -20, 20, -10, 21, -2, 19, 1, '6A5638', 1.4) dot(0, -46, 5.6, cream) rect(-1.6, -45, 3.4, 2.4, ink) F.blob({ -6, -47, -5, -52, 5, -52, 6, -47, 0, -49 }, ink) oval(0, -52, 9, 1.8, ink) F.wedge(0, -52, 6, math.pi, 2 * math.pi, ink) end)
        at(290, 190, 0, 1.75, 1.75, function() line({ -2, -10, -3, 0 }, '5A5344', 4.4) line({ 3, -10, 3, 0 }, '5A5344', 4.4) F.blob({ -6, -8, -6, -20, 0, -23, 6, -20, 6, -8 }, 'A8A08C') line({ -4, -20, 3, -9 }, ink, 1.2) dot(0, -27, 5, cream) F.blob({ -7, -25, -7, -33, 0, -36, 7, -33, 7, -25, 3, -30, -4, -30 }, '3A362E') oval(1, -34, 7.6, 3.4, '5A5344', 1, 0.1) line({ 5, -18, 13, -12 }, 'A8A08C', 3) end)
        F.veil('CFC7B2', 184, 168, 0.8) F.stamp(PAD - 2, 72, { size = 60, c = ink, c2 = '7A3A1E', c3 = ink }) for i = 0, 3 do oval(56, 192 - i * 5, 27, 5, i % 2 == 0 and 'E3C48A' or 'C89A5A') end rect(51, 170, 10, 5, 'FFF2C0') for i = 0, 2 do F.flow({ 44 + i * 12, 166, 41 + i * 12, 158, 47 + i * 12, 150 }, 'FFFFFF', 1.4, 0.6) end
        local t = second() for i = 0, 2 do local x = (i * 137 + t * 61) % W line({ x, 0, x, 202 }, 'FFFFFF', 0.7, 0.35) end ring(W / 2, 101, 252, ink, 60, 0.35)
    end, paper = F.fade('2F2C26', '151310'),
}
