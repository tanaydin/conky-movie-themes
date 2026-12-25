-- Hachi: A Dog's Tale (2009): karlı istasyon önünde bekleyen köpek, saat 5, kiraz yaprakları, tren, top
local _ENV = F.env()
local gold, blue, snow, red, wood = 'D89A5A', '5E86A8', 'F4F6F8', 'C84A3A', '7A5640'
theme {
    font = 'P052', data = 'Quicksand', radius = 12,
    text = '34424E', dim = '8294A2', label = '9A5E26', accent = 'B4421E', warn = '9A6200', crit = 'C2301E',
    bars = { gold, blue, 'E08E8E', 'A3B0BA', red }, net = { blue, gold },
    names = { system = 'Bedridge Station', net = 'The 5 O’Clock Train', io = 'Buried Tennis Ball', proc = 'Waiting for Parker', weather = 'Ten Winters' }, title_h = 28,
    title = F.icon_title(function(x, y) oval(x, y + 3, 5, 4, '9A5E26') for i, q in ipairs({ { -6, -1.6 }, { -2.4, -5.6 }, { 2.4, -5.6 }, { 6, -1.6 } }) do oval(x + q[1], y + q[2], 2, 2.7, '9A5E26') end end, '34424E', { size = 17, dx = 25, rule = 'C2D0DA' }),
    -- karda pati izleri
    bar = F.cells(11, function(x, y, h, c, a, i) local o = i % 2 * 1.6 oval(x + 4.4, y + 7.4 + o, 2.8, 2.2, c, a) for k = -1, 1 do dot(x + 4.4 + k * 2.7, y + 3.4 + math.abs(k) * 1 + o, 1.2, c, a) end end, 'D0DAE2'),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '9CB8CE' }, { 1, 'F2F0EC' } }) F.hills(1211, 96, 10, 204, 'C5D3DE', 1, 50, true) for i = 0, 4 do F.pine(180 + i * 19, 146, 0.85, '8AA0B0') end at(326, 156, 0, 1, 1, function() rect(-84, -62, 168, 64, 'B87A5A') for j = 0, 7 do rect(-84, -60 + j * 8, 168, 1, 'A0664A') end poly({ -98, -58, -62, -92, 62, -92, 98, -58 }, '4E5A66') F.blob({ -98, -58, -62, -94, 62, -94, 98, -58, 84, -64, 56, -86, -56, -86, -84, -64 }, snow) rect(-17, -40, 34, 42, wood) for i = 0, 1 do rect(-13 + i * 14, -35, 12, 18, 'FFE9A8') end for _, x in ipairs({ -66, -42, 32, 56 }) do rrect(x, -44, 14, 24, 4, 'FFE9A8') rect(x + 6, -44, 2, 24, wood) glow(x + 7, -32, 18, 'FFE9A8', 0.6) end dot(0, -74, 14, wood) dot(0, -74, 12, 'FFFDF4') line({ 0, -74, 0, -83 }, '2E3840', 1.6) line({ 0, -74, 4.4, -67.4 }, '2E3840', 2.2) end)
        F.blob({ -20, 214, -20, 162, 100, 156, 220, 164, 320, 156, 430, 164, 430, 214 }, snow) rect(394, 100, 4, 66, '2E3840') rrect(387, 86, 18, 17, 3, '2E3840') rect(390, 89, 12, 11, 'FFE9A8') glow(396, 94, 34, 'FFE9A8', 0.8) F.blob({ 385, 87, 396, 78, 407, 87 }, snow)
        at(272, 196, 0, 1.25, 1.25, function() local c, l = gold, 'FBEFDC' oval(2, 1, 26, 4, 'C2D0DA') F.blob({ 11, -8, 22, -14, 24, -27, 13, -31, 9, -23, 16, -20 }, c) F.blob({ -14, 0, -13, -26, -7, -38, 6, -34, 15, -14, 16, 0 }, c) F.blob({ -11, -1, -11, -22, -6, -30, -1, -20, -2, -1 }, l) line({ -9, -14, -9, 0 }, l, 5) F.blob({ -18, -42, -15, -53, -4, -57, 6, -52, 6, -41, -3, -34, -13, -35 }, c) F.blob({ -20, -38, -15, -45, -7, -45, -5, -37, -12, -33 }, l) poly({ -12, -51, -12, -64, -3, -55 }, c) poly({ -1, -55, 5, -65, 8, -50 }, c) dot(-19, -40, 2, '2E2420') dot(-10, -46, 1.6, '2E2420') line({ -10, -31, 6, -33 }, red, 3) dot(-7, -29, 1.8, 'F2C84A') end)
        local r, t = random(1212), second() for i = 1, 16 do local x, y = (r(0, W) + math.sin(t / 4 + i) * 9) % W, (r(0, 204) + t * r(0.8, 2)) % 204 oval(x, y, 2.6, 1.5, 'F0A8B4', 0.9, i) end F.veil('BCCEDC', 184, 160, 0.7) F.stamp(PAD - 2, 72, { size = 60, c = '2E3E4C', c2 = 'A85418', c3 = '34424E', sub = 'Quicksand' }) dot(44, 188, 11, 'C8DC4A') F.flow({ 35, 183, 43, 187, 41, 198 }, 'FFFFFF', 1.8) for i = 0, 2 do local x, y = 78 + i * 28, 192 - i % 2 * 9 oval(x, y, 4.4, 3.4, 'B4C6D4') for k = -1, 1 do dot(x + k * 4, y - 6 + math.abs(k) * 1.4, 1.8, 'B4C6D4') end end
    end, paper = F.fade('FAFBFC', 'E4EBF1'), overlay = function() F.snow(50, 'FFFFFF', 0.95, 0, 170, 1213) end,
}
