-- Citizen Kane (1941): kar küresi, şato ve kapı, dev kürsü, gazete rotatifi, kızak
local _ENV = F.env()
theme {
    font = 'Noto Serif Display', data = 'P052', radius = 2,
    text = 'EFEDE6', dim = 'A09D95', label = 'DCD6C6', accent = 'FFF1C6', warn = 'DDAE62', crit = 'E8755E',
    bars = { 'EFEDE6', 'BDBBB4', 'D8C48E', '87857F', 'C86A4A' }, net = { 'EFEDE6', 'D8C48E' },
    names = { system = 'Xanadu', net = 'Inquirer Newsroom', io = 'Crates in the Basement', proc = 'Declaration of Principles', weather = 'Snow over Colorado' }, title_h = 29,
    title = function(y, name, note) rect(PAD, y + 1, F.INNER, 0.8, 'A09D95') text(name, PAD, y + 18, 17, 'EFEDE6', 'l', true) if note then text(note, W - PAD, y + 17, 11, 'A09D95', 'r', false, 'P052') end rect(PAD, y + 23.4, F.INNER, 2, 'EFEDE6') end,
    -- gazete sütunları
    bar = F.cells(10, function(x, y, h, c, a) rect(x, y, 8, h, c, a) for i = 0, 3 do rect(x + 1.2, y + 1.6 + i * 2.3, i == 3 and 3.4 or 5.6, 0.9, '191816', 0.75) end end, '45433E'),
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '16161A' }, { 1, '6A6A6C' } }) dot(250, 40, 15, 'E4E2DA') F.cloud(232, 46, 0.8, '3A3A3E', 0.9) F.blob({ 200, 210, 240, 124, 262, 98, 300, 92, 320, 130, 360, 210 }, '26262A') at(278, 100, 0, 1, 1, function() local c = '131316' rect(-26, -20, 54, 26, c) rect(-20, -40, 12, 24, c) poly({ -23, -40, -14, -56, -5, -40 }, c) rect(8, -30, 16, 14, c) poly({ 5, -30, 16, -42, 27, -30 }, c) rect(-3, -27, 9, 10, c) rect(-16, -34, 4, 6, 'FFF1C6') end)
        for i = 0, 7 do rect(196 + i * 17, 118, 2.4, 84, '0B0B0D') poly({ 194 + i * 17, 120, 200 + i * 17, 120, 197 + i * 17, 108 }, '0B0B0D') end rect(190, 134, 136, 3, '0B0B0D') rect(190, 184, 136, 3, '0B0B0D') rrect(236, 144, 40, 32, 3, '0B0B0D') text('K', 256, 169, 26, 'DCD6C6', 'c', true)
        at(370, 140, 0, 1, 1, function() glow(0, 0, 66, 'FFFFFF', 0.25) dot(0, 0, 41, 'C9D2D6') dot(0, 0, 38, '6E7C84') clip(-40, -40, 80, 80, function() oval(0, 32, 37, 17, 'F6F6F2') rect(-11, 2, 22, 17, '4A3A30') poly({ -15, 3, 0, -10, 15, 3 }, 'F6F6F2') rect(-4, 8, 7, 6, 'FFE39A') F.pine(-21, 24, 0.55, '2E3A36') F.pine(21, 23, 0.5, '2E3A36') local t, r = second(), random(361) for i = 1, 34 do local x, y = r(-32, 32), (r(0, 66) + t * r(2, 6)) % 66 - 34 if x * x + y * y < 1300 then dot(x, y, r(0.7, 1.7), 'FFFFFF') end end end) oval(-15, -19, 6, 11, 'FFFFFF', 0.45, 0.7) rrect(-29, 36, 58, 15, 4, '2A1E18') rect(-33, 47, 66, 7, '1C1410') end)
        F.stamp(PAD - 2, 72, { size = 62, c = 'F4F2EA', c2 = 'FFF1C6', c3 = 'DCD9CE', sub = 'P052' }) at(66, 172, 0, 1, 1, function() rrect(-40, -9, 74, 7, 3, 'A8322A') F.flow({ -40, 5, 28, 5, 42, 0, 43, -10 }, '8E8A80', 2.4) for _, x in ipairs({ -28, 0, 22 }) do line({ x, -3, x, 5 }, '8E8A80', 2) end F.star(-4, -5.6, 3.4, 'F4F2EA') end)
    end, paper = F.fade('2A2927', '131312'),
}
