-- Raging Bull (1980): sis içindeki ringde leopar cüppe, siyah-beyaz, flaş patlamaları, kan kırmızısı tek vurgu
local _ENV = F.env()
local blk, wht, red = '0B0B0C', 'F0F0EE', 'D8202A'
theme {
    font = 'Liberation Sans', data = 'Liberation Sans', upper = true, radius = 0,
    text = wht, dim = '9A9A9C', label = 'D5D5D4', accent = 'FF5A60', warn = 'E8A85A', crit = 'FF3E48',
    bars = { wht, 'B9B9BA', red, '7E7E82', 'E08A5A' }, net = { wht, red },
    names = { system = 'The Bronx Bull', net = 'Ringside Radio', io = 'Home Movies', proc = 'Middleweights', weather = 'Madison Square Garden' },
    core = function(i) return 'Bout ' .. i end, title_h = 26,
    title = function(y, name, note) text(name, PAD, y + 15, 13.5, wht, 'l', true) if note then text(note, W - PAD, y + 14.5, 9.5, '9A9A9C', 'r') end for k = 0, 2 do rect(PAD, y + 19 + k * 2.4, F.INNER, k == 1 and 1.2 or 0.8, k == 1 and red or '9A9A9C') end end,
    -- film kareleri; dolu olanlar parlak
    bar = F.cells(9, function(x, y, h, c, a) rect(x, y, 8, h, a == 1 and '2A2A2C' or c, a) rect(x + 1, y + 2.6, 6, h - 5.2, c, a) for k = 0, 2 do rect(x + 1 + k * 2.4, y + 0.6, 1.3, 1.2, blk) rect(x + 1 + k * 2.4, y + h - 1.8, 1.3, 1.2, blk) end end, '3A3A3D', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '1A1A1C' }, { 1, '6E6E70' } }) local t, r = second(), random(881) for i = 1, 90 do dot(r(160, 420), r(98, 132), r(3, 6), '1E1E20') end local q = random(t // 2 + 9) for i = 1, 4 do local x, y = q(180, 416), q(40, 122) glow(x, y, q(16, 34), 'FFFFFF', 0.9) F.star(x, y, 9, 'FFFFFF', 1, 4, 0.2) end for i = 0, 2 do poly({ 212 + i * 84, 0, 226 + i * 84, 0, 262 + i * 84, 184, 182 + i * 84, 184 }, 'FFFFFF', 0.09) end
        poly({ 150, 204, 190, 158, 420, 158, 450, 204 }, 'C9C9C8') for i = 0, 6 do oval(180 + i * 40 + math.sin(t / 6 + i) * 9, 164 + i % 3 * 7, 46, 11, 'F0F0EE', 0.4) end
        at(304, 184, 0, 1.95, 1.95, function() local s = math.sin(t * 1.4) * 1.4 line({ -4, -18, -10, -9, -8, 0 }, blk, 5) line({ 4, -18, 9, -9, 11, 0 }, blk, 5) F.blob({ -13, -8, -13, -30, -7, -40, 0, -43, 7, -40, 13, -30, 13, -8, 0, -12 }, 'A9A49C') for i, p in ipairs({ { -8, -32 }, { -3, -26 }, { 4, -34 }, { 8, -26 }, { -9, -20 }, { -1, -17 }, { 6, -17 }, { 0, -37 }, { 10, -13 }, { -11, -12 } }) do ring(p[1], p[2], 1.7, blk, 1.2, 1, i, i + 4.6) end F.blob({ -7, -40, -6, -50, 0, -54, 6, -50, 7, -40 }, 'A9A49C') oval(0.6, -45, 3.6, 4.6, blk) line({ -11, -32, -18, -25 + s, -10, -27 + s }, 'A9A49C', 5) line({ 11, -32, 19, -27 - s, 14, -35 - s }, 'A9A49C', 5) dot(-8, -28 + s, 4.6, blk) dot(13, -38 - s, 4.6, blk) end)
        for i = 0, 2 do line({ 150, 116 + i * 17, 440, 110 + i * 19 }, i == 1 and red or 'E9E9E8', 3) end rect(196, 92, 9, 96, blk) rrect(193, 100, 15, 52, 3, 'E9E9E8')
        F.veil('161618', 200, 204, 0.93) F.stamp(PAD - 2, 72, { size = 58, c = wht, c2 = red, c3 = 'D9D9D8', upper = true }) for i = 0, 5 do rect(PAD + i * 21, 164, 18, 24, i == t % 6 and 'F0F0EE' or '4A4A4D') rect(PAD + i * 21 + 2, 169, 14, 14, i == t % 6 and '6E6E70' or '2A2A2C') end
    end, paper = F.fade('242427', '0B0B0C'),
}
