-- The Exorcist (1973): sokak lambası altındaki siluet, evin ışık huzmesi, merdivenler, soğuk nefes, tespih
local _ENV = F.env()
local lamp, fogc, green, blk = 'E3EAC8', '6E7E86', '9AB870', '090B0D'
theme {
    font = 'C059', data = 'Lato', radius = 1,
    text = 'E9ECE6', dim = '87939A', label = 'C5D6A6', accent = 'EDF4C6', warn = 'D8A650', crit = 'EE5E4A',
    bars = { green, 'A9BCC4', lamp, '6E7A82', 'C8604A' }, net = { 'A9BCC4', green },
    names = { system = 'Prospect Street', net = 'The Ouija Board', io = 'The Attic', proc = 'Legion', weather = 'Georgetown, Cold Air' }, title_h = 28,
    title = F.icon_title(function(x, y) line({ x, y - 9, x, y + 9 }, 'C5D6A6', 2) line({ x - 5, y - 4, x + 5, y - 4 }, 'C5D6A6', 2) end, 'E9ECE6', { size = 16, dx = 20, rule = '4A565C' }),
    -- tespih taneleri
    bar = function(x, y, w, h, pct, c, ghost) line({ x, y + 5.6, x + w, y + 5.6 }, '3A454C', 1) local n = w // 7 for i = 0, n - 1 do local p = (i + 0.5) / n * 100 local on = p <= pct dot(x + 3 + i * 7, y + 5.6, i % 5 == 4 and 3.7 or 2.6, on and c or p <= ghost and c or '2E383E', on and 1 or p <= ghost and 0.45 or 1) end end,
    clip = true, header_h = 206,
    header = function()
        grad(0, 0, W, 206, { { 0, '10161A' }, { 1, '4E6068' } }) local t = second() rect(296, 12, 134, 194, '161D21') poly({ 286, 14, 362, -34, 440, 14 }, '0E1316') for j = 0, 2 do for i = 0, 1 do local on = j == 0 and i == 0 rect(312 + i * 52, 34 + j * 50, 26, 36, on and 'F6F8DC' or '0C1114') F.frame(312 + i * 52, 34 + j * 50, 26, 36, 0, '2A353A', 2.4) rect(324 + i * 52, 34 + j * 50, 2, 36, '2A353A') rect(312 + i * 52, 51 + j * 50, 26, 2, '2A353A') end end poly({ 312, 34, 338, 34, 292, 206, 160, 206 }, 'F2F6D4', 0.2) poly({ 312, 40, 336, 68, 276, 206, 196, 206 }, 'F2F6D4', 0.15) glow(325, 52, 46, 'F6F8DC', 0.9)
        rect(236, 58, 4, 134, blk) F.blob({ 230, 58, 231, 42, 238, 36, 245, 42, 246, 58 }, blk) rect(232.6, 44, 11, 13, lamp) glow(238, 50, 60, lamp, 0.95) rect(0, 188, W, 18, '1A2226') for i = 0, 7 do oval(180 + i * 34 + math.sin(t / 7 + i) * 12, 180 + i % 3 * 8, 42, 9, 'A9BCC4', 0.24) end for i = 0, 15 do line({ 356 + i * 5, 206, 356 + i * 5, 176 }, blk, 1.4) end rect(354, 174, 76, 3, blk)
        at(270, 196, 0, 1.55, 1.55, function() F.man(0, 0, 1.12, blk, { coat = true, hat = true }) rrect(8, -15, 13, 10, 2, blk) F.flow({ 11, -15, 14.4, -19, 18, -15 }, blk, 1.4) end) for i = 0, 3 do local x = 384 + i * 14 F.flow({ x, -2, x - 7, 30, x + 4, 58 + i * 7 }, blk, 1.8) end
        F.veil(blk, 196, 206, 0.55) F.stamp(PAD - 2, 72, { size = 60, c = 'F6F8EE', c2 = green, c3 = 'D9E0DC' }) for i = 0, 6 do local w_ = 100 - i * 9 rect(PAD + i * 4.5, 198 - i * 6.4, w_, 6.4, i % 2 == 0 and '5E6E76' or '46545B') rect(PAD + i * 4.5, 198 - i * 6.4, w_, 1, 'A9BCC4', 0.5) end
    end, paper = F.fade('1E262A', '0A0D0F'),
}
