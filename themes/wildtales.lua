-- Wild Tales (2014): altı öykü kartı; uçak, zehir, yol öfkesi, dinamit, teklif, düğün pastası
local _ENV = F.env()
local yel, red, blue, blk, cream, green = 'F8C02E', 'E0402A', '3A7EB0', '1C1814', 'FBF0DA', '5E9A5A'
theme {
    font = 'League Spartan', data = 'Lato', upper = true, radius = 3,
    text = '2A201A', dim = '8A745E', label = 'B8321A', accent = 'C82E16', warn = 'A45C00', crit = 'C41C10',
    bars = { red, blue, 'E0A01E', green, '8E5AA0' }, net = { blue, red },
    names = { system = 'Pasternak', net = 'Las Ratas', io = 'El Más Fuerte', proc = 'Bombita', weather = 'Hasta Que la Muerte' },
    core = function(i) return 'Story ' .. i end, title_h = 27,
    title = function(y, name, note, i) local c = ({ blue, green, yel, red, '8E5AA0' })[i] or red text(tostring(i), PAD + 8, y + 18, 23, c, 'c', true) text(name, PAD + 24, y + 16, 15.5, '2A201A', 'l', true) if note then text(note, W - PAD, y + 15, 10, '8A745E', 'r', false, 'Lato') end poly({ PAD + 24, y + 21, W - PAD, y + 20, W - PAD, y + 22, PAD + 24, y + 23.4 }, c) end,
    -- yanan fitil ve kıvılcım
    bar = function(x, y, w, h, pct, c, ghost) line({ x, y + 5.5, x + w, y + 5.5 }, 'DCC8A6', 3) if ghost > pct then line({ x, y + 5.5, x + w * ghost / 100, y + 5.5 }, c, 3, 0.35) end local l = math.max(4, w * pct / 100) line({ x, y + 5.5, x + l, y + 5.5 }, c, 4) for i = 0, l // 6 - 1 do line({ x + i * 6 + 1, y + 7.4, x + i * 6 + 4, y + 3.6 }, cream, 0.9, 0.7) end local t = second() for i = 0, 6 do local a = i * 0.9 + t line({ x + l, y + 5.5, x + l + math.cos(a) * 6.4, y + 5.5 + math.sin(a) * 6 }, i % 2 == 0 and yel or red, 1.3) end dot(x + l, y + 5.5, 2.2, 'FFFFFF') end,
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, yel) local t = second() for i, q in ipairs({ { 0, 0, blue }, { 1, 0, '3A5E46' }, { 2, 0, 'E89A4A' }, { 0, 1, '6E6A7A' }, { 1, 1, 'C9B48E' }, { 2, 1, '6A2A4A' } }) do local x, y = 180 + q[1] * 79, 12 + q[2] * 92 rect(x, y, 73, 86, blk) rect(x + 2.4, y + 2.4, 68.2, 81.2, q[3]) clip(x + 2.4, y + 2.4, 68.2, 81.2, function() at(x + 36.5, y + 43, 0, 1, 1, function()
            if i == 1 then F.cloud(-10, -24, 0.5, 'FFFFFF', 0.9) at(0, 0, 0.55, 1, 1, function() F.blob({ -30, 0, -24, -6, 18, -6, 29, 0, 18, 6, -24, 6 }, 'FFFFFF') poly({ 4, 0, -12, 21, -18, 21, -6, 0 }, 'D5DEE4') poly({ 2, -4, -10, -17, -15, -17, -6, -4 }, 'D5DEE4') poly({ -24, -3, -34, -16, -28, -17, -17, -4 }, red) for k = 0, 5 do dot(-13 + k * 5, -1, 1.2, blk) end end) rect(-36, 34, 73, 10, green)
            elseif i == 2 then oval(0, 20, 28, 8, 'FFFFFF') oval(0, 18, 19, 5, 'E9E2D0') for k = 0, 6 do rect(-13 + k * 4, 12 + k % 2 * 3, 11, 3, 'F2C84A') end at(6, -14, 0.6, 1, 1, function() rrect(-8, -13, 16, 22, 3, 'FFFFFF') rect(-5, -17, 10, 5, blk) dot(0, -4, 4.4, blk) rect(-3, 0, 6, 3, blk) end) for k = 0, 3 do dot(-7 - k * 2, 0 + k * 4, 1.3, 'B4F06A') end
            elseif i == 3 then poly({ -10, -14, 10, -14, 34, 44, -34, 44 }, '5A544E') rect(-1.4, -6, 2.8, 8, cream) rect(-2, 8, 4, 12, cream) F.car(-10, 14, 0.4, blk, 'sedan') F.car(12, 32, 0.52, red, 'classic', { flip = true }) dot(20, -28, 8, 'FFF2C0')
            elseif i == 4 then for k = -1, 1 do rrect(k * 11 - 5, -10, 10, 36, 2, red) end rect(-17, 2, 34, 4, blk) rect(-17, 14, 34, 4, blk) F.flow({ 0, -10, 5, -20, -3, -26, 4, -33 }, cream, 1.8) F.star(4, -33, 6 + t % 2 * 2, 'FFE08A', 1, 8, 0.4)
            elseif i == 5 then rrect(-24, -10, 48, 34, 4, '6E4A2E') rrect(-9, -17, 18, 8, 3, '4A3220') rect(-24, 2, 48, 3, '4A3220') for k = 0, 2 do rect(-17 + k * 12, -14, 10, 5, green) end dot(0, 5, 3, yel) rect(-36, 28, 73, 16, '8E7A56')
            else for k = 0, 2 do rrect(-25 + k * 7, 20 - k * 15, 50 - k * 14, 15, 2, 'FFFFFF') for m = 0, 5 - k do dot(-21 + k * 7 + m * 8.4, 21 - k * 15, 2.4, 'F6B8C8') end end F.man(-5, -10, 0.45, blk) F.man(6, -10, 0.45, 'FFFFFF', { dress = true }) line({ 12, -26, 26, 36 }, red, 2) end end) end) end
        F.stamp(PAD - 2, 72, { size = 58, c = blk, c2 = red, c3 = blk, upper = true, sub = 'Lato' }) at(58, 172, 0, 1, 1, function() F.star(0, 0, 27, red, 1, 12, 0.66) dot(0, 0, 13, yel) line({ -8, -5, -2, -2 }, blk, 2.4) line({ 8, -5, 2, -2 }, blk, 2.4) dot(-4, 0, 1.8, blk) dot(4, 0, 1.8, blk) rect(-6, 5, 12, 3.4, blk) end)
    end, paper = F.fade('FDF4E0', 'F6E3BE'),
}
