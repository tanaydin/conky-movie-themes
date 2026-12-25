-- Ratatouille (2007): şapkadaki küçük aşçı, bakır tavalar, sebze sarmalı, Paris çatıları
local _ENV = F.env()
local red, copper, green, yel, wine = 'D8452E', 'C87A42', '6E9A4A', 'F2C04A', '6A2A4A'
theme {
    font = 'Z003', data = 'Ubuntu', radius = 12,
    text = '3E2A20', dim = '8E7660', label = 'B0401E', accent = 'C4361A', warn = 'A86000', crit = 'C6281A',
    bars = { red, green, 'E0A82A', '9A6A8A', copper }, net = { green, red },
    names = { system = 'Chez Gusteau', net = 'Orders Up!', io = 'The Pantry', proc = 'Anyone Can Cook', weather = 'Rooftops of Paris' }, title_h = 28,
    title = function(y, name, note, i) for k = 0, 2 do local c = ({ red, green, yel, '9A6A8A' })[(i + k) % 4 + 1] dot(PAD + 5 + k * 6, y + 11, 7, 'FFFFFF') dot(PAD + 5 + k * 6, y + 11, 6.2, c) dot(PAD + 5 + k * 6, y + 11, 4.4, 'FFF6DC', 0.55) end text(name, PAD + 31, y + 18, 23, 'B0401E', 'l') if note then text(note, W - PAD, y + 16, 10.5, '8E7660', 'r', false, 'Ubuntu') end end,
    -- üst üste dizilmiş sebze dilimleri
    bar = F.cells(5.6, function(x, y, h, c, a, i) local C = { red, green, yel, '9A6A8A' } if a == 1 then oval(x + 3.4, y + h / 2, 3.6, 5.6, 'FFFFFF') oval(x + 3.4, y + h / 2, 3, 5, i % 3 == 0 and yel or c) oval(x + 3.8, y + h / 2, 1.5, 3.2, 'FFF6DC', 0.55) else oval(x + 3.4, y + h / 2, 2.4, 4.4, c, a) end end, 'E6D3B4', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, 'F8D9A0' }, { 1, 'F2B878' } }) rrect(200, 14, 116, 104, 50, '7A5236') clip(206, 20, 104, 98, function() grad(206, 20, 104, 98, { { 0, '3E4A8A' }, { 1, 'F0A08A' } }) poly({ 256, 118, 262, 60, 264, 34, 266, 60, 272, 118 }, '2A2A4E') rect(256, 78, 16, 3, '2A2A4E') rect(253, 96, 22, 3, '2A2A4E') F.city(841, 118, 12, 26, '4A3A5E', 'FFD88A', 14, 26) end) rect(256, 20, 3, 98, '7A5236', 0)
        rect(322, 26, 98, 5, '5A3A26') for i, q in ipairs({ { 338, 12 }, { 368, 15 }, { 402, 13 } }) do rect(q[1] - 1.4, 30, 2.8, 22, '5A3A26') dot(q[1], 52 + q[2], q[2], copper) dot(q[1], 52 + q[2], q[2] * 0.76, 'E09A5E') dot(q[1] - q[2] * 0.3, 48 + q[2] * 0.8, q[2] * 0.2, 'FFFFFF', 0.7) end rect(150, 162, 280, 42, 'A86A42') rect(150, 158, 280, 6, 'C88A5E')
        local t = second() at(340, 158, 0, 1, 1, function() rect(-28, -30, 56, 30, copper) rrect(-31, -34, 62, 7, 3, 'E09A5E') rect(-44, -26, 16, 4, '5A3A26') rect(28, -26, 16, 4, '5A3A26') for i = 0, 2 do F.flow({ -14 + i * 14, -40, -18 + i * 14, -50, -10 + i * 14, -60, -15 + i * 14, -70 }, 'FFFFFF', 2.4, 0.6 - (i + t) % 3 * 0.15) end end)
        at(262, 158, 0, 1.12, 1.12, function() local g = '6E7E98' F.flow({ -12, -4, -30, -2, -38, -14, -32, -24 }, 'E8A8A0', 2.4) F.blob({ -14, 0, -16, -18, -8, -30, 8, -30, 15, -16, 13, 0 }, g) oval(1, -12, 8, 11, 'B9C2D0') oval(0, -38, 13, 11, g) oval(-12, -46, 7, 8, g) oval(-12, -46, 4.4, 5.4, 'E8A8A0') oval(12, -46, 7, 8, g) oval(12, -46, 4.4, 5.4, 'E8A8A0') F.blob({ -10, -48, -13, -62, -5, -70, 6, -70, 13, -61, 10, -48 }, 'FFFFFF') rect(-10, -52, 20, 6, 'EFEFEA') dot(-4, -39, 3, 'FFFFFF') dot(5, -39, 3, 'FFFFFF') dot(-3.4, -39, 1.5, '1E1A20') dot(5.4, -39, 1.5, '1E1A20') dot(1, -33, 2.6, 'E8868A') F.flow({ -4, -30, 1, -28, 6, -30 }, '3A2A30', 1.1) line({ 10, -22, 22, -30, 25, -38 }, g, 4) line({ 25, -34, 30, -56 }, '8E5E3A', 2.6) oval(31, -60, 4.4, 6, '8E5E3A') end)
        oval(214, 178, 30, 7, 'FFFFFF') for i = 0, 10 do local a = i * 0.57 dot(214 + math.cos(a) * (18 - i * 0.9), 174 + math.sin(a) * 4, 4, ({ red, green, yel, '9A6A8A' })[i % 4 + 1]) end for i = 0, 2 do dot(384 + i * 13, 182 - i % 2 * 5, 9, red) line({ 384 + i * 13, 173 - i % 2 * 5, 387 + i * 13, 169 - i % 2 * 5 }, green, 2.4) end
        F.stamp(PAD - 2, 74, { size = 68, c = '3E2A20', c2 = 'B8321A', c3 = '4A3226', sub = 'Ubuntu' }) at(56, 176, 0, 1, 1, function() rect(-18, 0, 36, 13, 'FFFFFF') for i = -1, 1 do dot(i * 13, -9 - (1 - math.abs(i)) * 5, 13, 'FFFFFF') end rect(-18, 0, 36, 3, 'E3D9CC') end)
    end, paper = F.fade('FFF8E8', 'F8E6C8'),
}
