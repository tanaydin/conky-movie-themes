-- Mr. Smith Goes to Washington (1939): Capitol kubbesi, tek ışıklı kürsü, mektup sepetleri, güvercin, izci kampı
local _ENV = F.env()
local navy, red, cream, gold = '22365E', 'B8322E', 'F6F0E0', 'D8AE5A'
theme {
    font = 'Bitstream Charter', data = 'Lato', radius = 4,
    text = '22304A', dim = '74829A', label = 'A82A28', accent = 'A82A28', warn = '9A5A00', crit = 'BE2420',
    bars = { '3A5E9A', red, 'C8983A', '8E9AAC', 'D8743A' }, net = { '3A5E9A', red },
    names = { system = 'The Senate Floor', net = 'Fifty Thousand Telegrams', io = 'Willett Creek Bill', proc = 'The Filibuster', weather = 'Cherry Trees, Potomac' },
    core = function(i) return 'Hour ' .. i * 6 end, title_h = 28,
    title = function(y, name, note) text(name, PAD, y + 16.4, 16, '22304A', 'l', true) if note then text(note, W - PAD, y + 15.6, 10.5, '74829A', 'r', false, 'Lato') end rect(PAD, y + 21, F.INNER, 2, red) rect(PAD, y + 24, F.INNER, 1, '3A5E9A') for i = -1, 1 do F.star(W / 2 + 30 + i * 13, y + 12, 3.6, i == 0 and red or '3A5E9A', 0) end end,
    -- beş köşeli yıldızlar
    bar = F.cells(9.4, function(x, y, h, c, a) F.star(x + 4.4, y + 5.8, 5.2, c, a, 5, 0.45) end, 'D0D6E0'),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '9ABCD8' }, { 1, 'F6EEDC' } }) F.cloud(230, 38, 1, 'FFFFFF', 0.85) F.cloud(396, 60, 0.9, 'FFFFFF', 0.85) at(304, 146, 0, 1, 1, function() local c, s = 'FBF8EE', 'C9CCCC' rect(-108, -30, 216, 32, c) rect(-108, -34, 216, 5, s) for i = 0, 25 do if math.abs(-104 + i * 8.4) > 26 then rect(-104 + i * 8.4, -28, 3.4, 26, s) end end rect(-30, -44, 60, 46, c) poly({ -34, -42, 0, -57, 34, -42 }, s) poly({ -26, -44, 0, -54, 26, -44 }, c) for i = 0, 6 do rect(-27 + i * 8.4, -39, 3, 38, s) end rect(-27, -72, 54, 18, c) for i = 0, 8 do rect(-25 + i * 6, -70, 2.6, 15, s) end F.blob({ -25, -72, -22, -92, 0, -106, 22, -92, 25, -72 }, c) for i = -2, 2 do F.flow({ i * 9, -73, i * 8, -90, i * 2, -104 }, s, 1) end rect(-5, -114, 10, 10, c) rect(-1.6, -124, 3.2, 11, s) end) rect(0, 146, W, 58, '7A9A6A')
        rect(170, 158, 260, 46, '5E3E28') for i = 0, 7 do F.frame(174 + i * 32, 164, 27, 38, 2, '7A5438', 1.4) end at(306, 160, 0, 1.42, 1.42, function() F.blob({ -10, 0, -10, -30, -4, -36, 4, -36, 10, -30, 10, 0 }, navy) poly({ -4, -35, 4, -35, 0, -18 }, 'FFFFFF') poly({ -1.4, -33, 1.4, -33, 2, -20, 0, -17, -2, -20 }, red) dot(0, -42, 5.6, 'F0CCA6') F.blob({ -6, -42, -7, -49, 0, -52, 6, -50, 6, -44, 3, -47, -3, -46 }, '3A2A1E') line({ 9, -31, 17, -40, 16, -53 }, navy, 4) rect(12, -61, 9, 11, 'FFFFFF') line({ -9, -31, -16, -20, -12, -8 }, navy, 4) end) for i, x in ipairs({ 212, 248, 366, 400 }) do at(x, 166, 0, 1, 1, function() rrect(-15, -11, 30, 16, 3, 'B98E52') local r = random(1100 + i) for k = 0, 5 do at(r(-11, 11), -12 - r(0, 9), r(-0.5, 0.5), 1, 1, function() rect(-7, -4, 14, 9, 'FFFDF4') line({ -7, -4, 0, 1, 7, -4 }, '9AA4B0', 0.8) end) end end) end
        local t = second() local k = t % 40 / 40 F.bird(196 + k * 200, 86 - math.sin(k * 3.14) * 40, 1.2, '4A5A74') F.veil('BCD2DE', 186, 146, 0.75) F.stamp(PAD - 2, 72, { size = 58, c = navy, c2 = red, c3 = navy }) at(56, 176, 0, 1, 1, function() rect(-26, -20, 1.8, 42, '7A5438') for i = 0, 6 do F.flow({ -24, -17 + i * 3.6, -4, -15 + i * 3.6 + math.sin(t) * 1.5, 24, -18 + i * 3.6 }, i % 2 == 0 and red or 'FFFFFF', 3.8) end rect(-24, -19, 21, 14, navy) for j = 0, 1 do for i = 0, 2 do F.star(-20 + i * 7, -15 + j * 6, 1.9, 'FFFFFF', 1) end end end)
    end, paper = F.fade('FBF7EC', 'EDE6D4'),
}
