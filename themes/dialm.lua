-- Dial M for Murder (1954): dev telefon, M tuşu, makas, anahtar, kırmızı elbise, saat
local _ENV = F.env()
local red, brass, blk, green = 'C8242E', 'DDB262', '15120F', '3E5A4E'
theme {
    font = 'C059', data = 'Liberation Sans', radius = 3,
    text = 'F4E9DA', dim = 'B09C8A', label = brass, accent = 'FFDE9E', warn = 'EDA44A', crit = 'FF6A58',
    bars = { red, brass, '8EB0A2', '95877A', 'E8804A' }, net = { '8EB0A2', red },
    names = { system = 'Maida Vale 61', net = 'Party Line', io = 'Key on the Fifth Stair', proc = 'The Perfect Murder', weather = 'Charrington Gardens' }, title_h = 27,
    title = F.icon_title(function(x, y, i) dot(x, y, 8, brass) dot(x, y, 5.4, blk) text(({ '1', '2', '3', '4', '5', '6' })[i], x, y + 3.4, 9, 'F4E9DA', 'c', true, 'Liberation Sans') end, 'F4E9DA', { size = 16, dx = 25, rule = '6E5442' }),
    -- telefon kadranı delikleri
    bar = F.cells(10, function(x, y, h, c, a) dot(x + 4.4, y + h / 2, 4.5, c, a) dot(x + 4.4, y + h / 2, 2.5, blk, a == 1 and 1 or 0.6) end, '564438', 0.99),
    clip = true, header_h = 202,
    header = function()
        rect(0, 0, W, 202, green) for i = 0, 12 do rect(i * 34, 0, 16, 202, '465F54') end rect(0, 160, W, 42, '4A2A1C') rect(0, 158, W, 4, '6E4028') poly({ 330, 0, 412, 0, 412, 130, 330, 130 }, '1E2A34') for i = 0, 2 do F.blob({ 322 + i * 8, -4, 332 + i * 8, -4, 330 + i * 5, 140, 320 + i * 5, 140 }, 'A8342E') F.blob({ 420 - i * 8, -4, 410 - i * 8, -4, 412 - i * 5, 140, 424 - i * 5, 140 }, 'A8342E') end
        local cx, cy = 272, 106 F.blob({ 200, 176, 206, 128, 232, 74, 312, 74, 338, 128, 344, 176 }, blk) rrect(196, 166, 152, 16, 7, blk) F.blob({ 192, 74, 190, 46, 208, 32, 236, 40, 308, 40, 336, 32, 354, 46, 352, 74, 330, 76, 316, 60, 228, 60, 214, 76 }, blk) F.flow({ 206, 42, 240, 47, 304, 47, 338, 42 }, '4A443E', 3) local a = second() % 6 < 3 and second() % 3 * 0.5 or 0
        dot(cx, cy + 14, 43, brass) dot(cx, cy + 14, 39, 'EFE4CC') at(cx, cy + 14, a, 1, 1, function() for i = 0, 9 do local q = -0.9 - i * 0.5 dot(math.cos(q) * 29, math.sin(q) * 29, 6.4, blk) end end) local L = { 'ABC', 'DEF', 'GHI', 'JKL', 'M', 'NOP', 'RST', 'UVW', 'XY', '0' } for i = 0, 9 do local q = -0.9 - i * 0.5 text(L[i + 1], cx + math.cos(q) * 29, cy + 14 + math.sin(q) * 29 + (i == 4 and 4.4 or 2), i == 4 and 12 or 5, i == 4 and 'FF4A4A' or 'F4E9DA', 'c', true, 'Liberation Sans') end dot(cx, cy + 14, 14, red) text('M', cx, cy + 20, 17, 'FFFFFF', 'c', true)
        F.man(382, 192, 1.8, red, { dress = true }) dot(382, 192 - 65, 7.4, 'F2CBA4') F.blob({ 372, 128, 372, 116, 382, 111, 392, 116, 392, 128, 388, 120, 377, 120 }, 'E8C06A') F.veil('3A5448', 190, 158, 0.92)
        F.stamp(PAD - 2, 72, { size = 58, c = 'F8EEDC', c2 = brass, c3 = 'EADCC8' }) at(56, 176, -0.5, 1, 1, function() line({ -4, 4, 34, -7 }, 'D5DADC', 3.4) line({ -4, -4, 34, 7 }, 'AEB6BC', 3.4) ring(-11, 8, 7, brass, 3) ring(-11, -8, 7, brass, 3) end) at(118, 182, 0.1, 1, 1, function() ring(-10, 0, 6.4, brass, 2.6) rect(-4, -1.4, 26, 2.8, brass) rect(14, 0, 2.6, 7, brass) rect(19, 0, 2.6, 6, brass) end)
    end, paper = F.fade('3A251C', '1B110D'),
}
