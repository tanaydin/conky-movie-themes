-- To Kill a Mockingbird (1962): ağaç kovuğundaki hediyeler, bülbül, veranda, adliye çanı
local _ENV = F.env()
local bark, ivory = '5A4636', 'F0E8D6'
local function mock(x, y, s, c) at(x, y, 0, s, s, function() F.blob({ -10, 0, -3, -9, 8, -8, 12, -2, 4, 5, -6, 5 }, c) dot(11, -8, 5, c) poly({ 15, -9, 23, -7, 15, -6 }, '4A3A2A') F.blob({ -9, -1, -25, 5, -27, 9, -8, 5 }, c) F.blob({ -7, -2, 2, -5, 5, 1, -7, 4 }, '6E6A62') dot(12.6, -9, 0.9, 'FFFFFF') line({ 0, 5, -1, 11 }, '4A3A2A', 1) line({ 3, 5, 3, 11 }, '4A3A2A', 1) end) end
theme {
    font = 'C059', data = 'Lato', radius = 5,
    text = ivory, dim = 'AFA18E', label = 'DDBE90', accent = 'F8DDA8', warn = 'E4A452', crit = 'E87660',
    bars = { 'D0A468', '9DB0A0', 'E4D6B4', '948878', 'D87A4E' }, net = { '9DB0A0', 'D0A468' },
    names = { system = 'Maycomb Courthouse', net = 'Porch Talk', io = 'The Knothole', proc = 'The Jury', weather = 'Summer, 1932' }, title_h = 27,
    title = F.icon_title(function(x, y) mock(x - 1, y + 3, 0.62, 'DDBE90') end, 'DDBE90', { size = 16, dx = 25, rule = '7E6A54' }),
    -- pastel boya kalemleri
    bar = F.cells(16, function(x, y, h, c, a, i) rrect(x, y + 1.4, 10, h - 3, 1, c, a) poly({ x + 10, y + 1.8, x + 14.6, y + h / 2, x + 10, y + h - 1.8 }, c, a) if a == 1 then rect(x + 2, y + 1.4, 1.2, h - 3, '241C16', 0.45) rect(x + 7, y + 1.4, 1.2, h - 3, '241C16', 0.45) end end, '51443A', 0.99),
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, 'A9AFA8' }, { 1, 'EFE6D0' } }) F.hills(341, 148, 6, 202, 'B0A68E', 1, 60) at(222, 166, 0, 1, 1, function() rect(-24, -52, 74, 52, 'E9E2D0') poly({ -31, -52, 13, -76, 57, -52 }, '7E7466') for i = 0, 3 do rect(-22 + i * 22, -52, 4, 52, 'FFFFFF') end rect(4, -34, 13, 34, '6E6252') rect(-31, -3, 88, 5, 'A89C86') end)
        F.blob({ 304, 210, 312, 130, 306, 60, 300, -10, 372, -10, 366, 60, 374, 130, 392, 210 }, bark) F.blob({ 314, 30, 270, 6, 226, 12, 200, -6, 260, -12, 320, 0 }, bark) F.blob({ 362, 50, 400, 22, 430, 26, 430, 10, 396, 8, 360, 30 }, bark) local r = random(342) for i = 0, 14 do local x = r(312, 366) F.flow({ x, r(0, 60), x + r(-4, 4), r(70, 130), x + r(-5, 5), r(150, 200) }, '45352A', 1.4) end
        oval(338, 112, 21, 29, '45352A') oval(338, 113, 16, 24, '1C1510') dot(331, 128, 4.6, 'E8C25A') ring(345, 126, 5, 'D5DADC', 1.6) rect(343, 106, 3, 17, 'D8604A') at(333, 113, 0, 1, 1, function() rrect(-3, -8, 6, 12, 2, ivory) dot(0, -10, 3, ivory) end) F.star(347, 111, 3.6, 'F8DDA8')
        mock(233, 77, 1.05, 'E9E4D8') for i, q in ipairs({ { 270, 0.86, 'C86A4A' }, { 290, 1, '5E7E98' } }) do F.man(q[1], 186, q[2], q[3], { arm = { 10, -20 } }) end F.stamp(PAD - 2, 72, { size = 58, c = '2E241C', c2 = '8E4A22', c3 = '3A2E24' })
    end, paper = F.fade('3E3229', '1E1813'),
}
