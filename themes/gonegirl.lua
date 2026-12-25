-- Gone Girl (2014): kayıp ilanı, nehir kıyısı ve bulutlar, hediye zarfları, tükenen günlük, soğuk mavi
local _ENV = F.env()
local blue, pale, red, blk = '3E6A86', 'C9DCE4', 'C8342E', '16202A'
theme {
    font = 'Lato', data = 'Lato', radius = 4,
    text = 'E9F0F2', dim = '8BA2AE', label = 'A9D0E0', accent = 'F0B8B0', warn = 'E3A65A', crit = 'F0645A',
    bars = { '6EB0CC', red, 'D9D2BC', '7E929E', 'E08A5A' }, net = { '6EB0CC', 'D9D2BC' },
    names = { system = 'North Carthage', net = 'Cable News, Live', io = 'The Diary', proc = 'Treasure Hunt', weather = 'The Mississippi, July 5' },
    core = function(i) return 'Clue ' .. i end, title_h = 27,
    title = function(y, name, note, i) local w_ = 0 text(name, PAD, y + 16, 16, 'E9F0F2', 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, '8BA2AE', 'r') end rect(PAD, y + 22, F.INNER, 1, '8BA2AE', 0.6) rect(PAD, y + 21.4, 40 + i * 14, 2.2, red) end,
    -- numaralı ipucu zarfları
    bar = F.cells(14, function(x, y, h, c, a, i) rect(x, y + 0.8, 12, h - 1.6, c, a) line({ x, y + 1, x + 6, y + 5.6, x + 12, y + 1 }, blk, 0.9, 0.6) if a == 1 then dot(x + 6, y + 5.4, 1.7, red) end end, '35485A', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '6E96AC' }, { 0.6, 'DCE4E0' }, { 1, 'A9BCC0' } }) for i = 0, 8 do F.cloud(180 + i * 31, 20 + i * 17 % 48, 1.1 + i % 3 * 0.3, 'F4F8F8', 0.6) end F.hills(941, 112, 5, 140, '4E6A6A', 1, 40, true) rect(0, 122, W, 82, blue) for i = 0, 15 do rect((i * 43 + second()) % 440 - 20, 128 + i * 11 % 68, 34, 1.6, pale, 0.5) end for i = 0, 2 do line({ 176 + i * 120, 112, 176 + i * 120, 58 }, blk, 0.01, 0) end F.flow({ 166, 104, 230, 74, 290, 104, 350, 74, 420, 104 }, blk, 1.8) for _, x in ipairs({ 230, 350 }) do rect(x - 2, 62, 4, 52, blk) end rect(166, 103, 254, 3.4, blk) for i = 0, 22 do local x = 172 + i * 11 line({ x, 104, x, 104 - math.abs(math.cos((x - 230) / 120 * math.pi)) * 26 }, blk, 0.6, 0.7) end
        at(304, 142, -0.05, 1, 1, function() rect(-45, -66, 90, 118, 'FBFAF4') rect(-45, -66, 90, 20, red) text('MISSING', 0, -51, 16, 'FFFFFF', 'c', true) rect(-30, -40, 60, 58, 'A9C4CE') F.blob({ -21, 18, -17, 4, -6, -1, 6, -1, 17, 4, 21, 18 }, '5E7E8E') oval(0, -13, 10, 13, 'F0D2B8') F.blob({ -13, 0, -14, -20, -6, -31, 7, -31, 14, -20, 13, 0, 9, -10, 7, -22, -6, -22, -9, -10 }, 'E3BE6E') if second() % 10 < 5 then rect(-10, -18, 20, 6, blk) else dot(-4, -14, 1.2, blk) dot(4, -14, 1.2, blk) end line({ -3, -6, 3, -6 }, 'C86A5E', 1.4) for i = 0, 2 do rect(-30, 25 + i * 7, 60 - i * 14, 2.6, '7E8E96') end for _, q in ipairs({ { -40, -62 }, { 40, -62 } }) do dot(q[1], q[2], 2.4, 'E8BC4A') end end)
        F.blob({ 356, 212, 362, 160, 380, 148, 398, 160, 408, 212 }, blk) dot(380, 138, 11, blk) F.veil('A2BCC8', 190, 122, 0.8)
        F.stamp(PAD - 2, 72, { size = 60, c = blk, c2 = 'A8241E', c3 = blk }) for i = 0, 2 do at(38 + i * 38, 172, -0.12 + i * 0.12, 1, 1, function() rect(-17, -11, 34, 23, 'FBFAF4') line({ -17, -11, 0, 3, 17, -11 }, '9AAAB0', 1.1) dot(0, 3, 6, red) text(tostring(i + 1), 0, 6.4, 9, 'FFFFFF', 'c', true) end) end
    end, paper = F.fade('24323E', '10181F'),
}
