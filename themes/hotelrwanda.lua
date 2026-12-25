-- Hotel Rwanda (2004): otel kapısı ve havuz, radyo, palmiyeler, yağmur, kravatlı müdür, mavi kasklar
local _ENV = F.env()
local green, yel, blue, blk, cream = '3E8A54', 'F2C23E', '4E9AD0', '14180F', 'F6F0DC'
local function palm(x, y, s, c) F.flow({ x, y, x + 3 * s, y - 24 * s, x - s, y - 50 * s }, c, 4 * s) for i, q in ipairs({ { -28, -44 }, { -22, -62 }, { -4, -72 }, { 18, -66 }, { 28, -48 }, { 20, -34 } }) do F.blob({ x - s, y - 50 * s, x + q[1] * 0.5 * s, y + (q[2] - 9) * s, x + q[1] * s, y + (q[2] + 7) * s, x + q[1] * 0.4 * s, y + (q[2] + 3) * s }, c) end end
theme {
    font = 'League Spartan', data = 'Lato', radius = 5,
    text = 'F2F2E2', dim = '9EAC94', label = 'F2D47A', accent = 'FFE89A', warn = 'F0A43C', crit = 'F2644A',
    bars = { '6EC086', yel, blue, '8A9A84', 'E8743E' }, net = { blue, yel },
    names = { system = 'Hôtel des Mille Collines', net = 'The Fax Machine', io = 'The Store Room', proc = 'Guests in Every Room', weather = 'Kigali, Rainy Season' },
    core = function(i) return 'Floor ' .. i end, title_h = 27,
    title = function(y, name, note) F.wedge(PAD + 8, y + 16, 7, math.pi, 2 * math.pi, yel) rect(PAD, y + 17, 16, 2, yel) dot(PAD + 8, y + 7.6, 1.6, yel) text(name, PAD + 25, y + 16, 15.5, 'F2F2E2', 'l', true) if note then text(note, W - PAD, y + 15, 10.5, '9EAC94', 'r', false, 'Lato') end rect(PAD + 25, y + 21.6, F.INNER - 25, 1.4, green) end,
    -- otel anahtarlıkları
    bar = F.cells(10, function(x, y, h, c, a) ring(x + 4, y + 2.6, 2.1, c, 1.2, a) F.blob({ x + 2.6, y + 5, x + 6, y + 5, x + 7.4, y + 8, x + 6, y + 11, x + 2.4, y + 11, x + 0.8, y + 8 }, c, a) end, '33422F', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '3E5E5A' }, { 0.6, 'D8A85A' }, { 1, 'F2D89A' } }) for i = 0, 3 do F.hills(1250 + i, 84 + i * 13, 13, 204, ({ '7E9A78', '66865E', '4E744A', '3E6440' })[i + 1], 1, 44 - i * 4, true) end at(310, 156, 0, 1, 1, function() rect(-88, -100, 176, 100, cream) for j = 0, 4 do rect(-88, -84 + j * 17, 176, 3, 'D5C9A8') for i = 0, 11 do rect(-82 + i * 14.4, -96 + j * 17, 9, 10, (i * 5 + j * 3 + second() // 15) % 4 == 0 and 'FFD86A' or '5E7A84') end end rect(-46, -20, 92, 6, green) rect(-40, -14, 4, 14, 'A89C7E') rect(36, -14, 4, 14, 'A89C7E') rect(-15, -14, 30, 14, 'FFE9A8') rect(-54, -114, 108, 13, green) text('MILLE COLLINES', 0, -104.4, 9, cream, 'c', true) end)
        palm(202, 178, 1.15, blk) palm(412, 176, 1.05, blk) rect(0, 156, W, 48, '5E7A4E') oval(320, 182, 84, 13, cream) oval(320, 182, 76, 10, blue) for i = 0, 3 do rect(276 + i * 24, 178 + i % 2 * 6, 17, 1.4, 'E3F4FA') end for i, x in ipairs({ 366, 388 }) do at(x, 194, 0, 0.95, 0.95, function() F.man(0, 0, 1.05, '6E8068') F.wedge(0, -38, 6.4, math.pi, 2 * math.pi, blue) rect(-7, -39, 14, 1.8, blue) end) end
        at(248, 200, 0, 1.5, 1.5, function() F.man(0, 0, 1.12, '2A3244', { coat = true }) poly({ -3.4, -33, 3.4, -33, 0, -20 }, 'FFFFFF') poly({ -1.2, -32, 1.2, -32, 1.6, -23, 0, -20, -1.6, -23 }, 'C8342A') dot(0, -40, 5, '6E4430') F.wedge(0, -41, 5.4, math.pi, 2 * math.pi, blk) end) F.rain(45, 'F6F6EA', 0.35, 0, 190, 0.08) F.veil('6E7E5C', 186, 154, 0.6)
        F.stamp(PAD - 2, 72, { size = 58, c = 'FFFFFF', c2 = 'FFE08A', c3 = 'F8F4E4' }) at(56, 178, 0, 1, 1, function() rrect(-32, -18, 64, 36, 5, '3A2A1C') rrect(-29, -15, 58, 30, 3, '5E4630') dot(-15, 0, 11, blk) for i = 0, 3 do ring(-15, 0, 2 + i * 2.6, '8E7A5A', 0.8) end rect(3, -10, 22, 9, 'FFE9A8') local k = second() % 20 rect(5 + k * 0.9, -10, 1.4, 9, 'C8342A') dot(8, 8, 3, yel) dot(20, 8, 3, yel) line({ 26, -18, 40, -40 }, 'B9BEB4', 1.4) for i = 0, 2 do ring(40, -40, 5 + i * 5, yel, 1.2, 0.8 - i * 0.2, -1, 0.7) end end)
    end, paper = F.fade('27342A', '10170F'),
}
