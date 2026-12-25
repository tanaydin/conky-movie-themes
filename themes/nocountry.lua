-- No Country for Old Men (2007): boş Teksas ufku, yazı tura, benzinci, kapı altı ışığı, tel çit
local _ENV = F.env()
local sand, sky, blk = 'C8A46E', '8EB0B8', '1C1712'
theme {
    font = 'Liberation Sans', data = 'Lato', radius = 1,
    text = 'F0E8D8', dim = 'A89A84', label = 'D9BE8E', accent = 'F8E0AC', warn = 'E09E4A', crit = 'E2644A',
    bars = { 'D9A85E', '94B4BA', 'E3D4B4', '8A8072', 'CC5A3C' }, net = { '94B4BA', 'D9A85E' },
    names = { system = 'Terrell County', net = 'Transponder', io = 'The Satchel', proc = 'Friendo', weather = 'West Texas, 1980' }, title_h = 26,
    title = function(y, name, note) text(name, PAD, y + 15.5, 14.5, 'F0E8D8', 'l', true) if note then text(note, W - PAD, y + 15, 10.5, 'A89A84', 'r', false, 'Lato') end rect(PAD, y + 21.4, F.INNER, 0.9, 'A89A84') for i = 0, 12 do local x = PAD + 14 + i * 29 line({ x - 3, y + 24, x + 3, y + 19 }, 'D9BE8E', 1) line({ x - 3, y + 19, x + 3, y + 24 }, 'D9BE8E', 1) end end,
    -- verici sinyali
    bar = function(x, y, w, h, pct, c, ghost) for i = 0, w // 6 - 1 do local p, k = (i + 0.5) / (w // 6) * 100, 2 + (i / (w // 6)) * (h - 2) local on = p <= pct rect(x + i * 6, y + h - k, 3.6, k, (on or p <= ghost) and c or '4A4236', on and 1 or p <= ghost and 0.4 or 1) end end,
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '6E98A6' }, { 0.65, 'F0D8A0' }, { 1, 'E8B878' } }) for i = 0, 4 do oval(200 + i * 58, 34 + i * 13 % 34, 60, 4, 'FFFFFF', 0.35) end F.hills(551, 128, 7, 202, '9A8058', 1, 60) rect(0, 138, W, 64, sand) poly({ 300, 136, 308, 136, 392, 202, 214, 202 }, '6A625A') for i = 0, 4 do local k = (i / 4) ^ 2 rect(302.8 - k * 2, 140 + k * 50, 2.4 + k * 5, 3 + k * 11, 'F4DC8A') end
        for i = 0, 6 do local k = i / 6 local x = 296 - k * 130 line({ x, 146 + k * 46, x, 130 + k * 14 }, blk, 1 + k * 2) if i < 6 then local n = 296 - (i + 1) / 6 * 130 for j = 0, 1 do line({ x, 133 + k * (22 + j * 14) + j * 4, n, 133 + (i + 1) / 6 * (22 + j * 14) + j * 4 }, blk, 0.8) end end end
        at(362, 146, 0, 1, 1, function() rect(-26, -22, 50, 22, 'E9E0C8') rect(-36, -31, 68, 7, 'B8402E') rect(-33, -24, 3, 24, blk) rect(-16, -16, 13, 12, '6E98A6') rect(4, -17, 11, 17, '4A4236') rect(-30, -13, 7, 13, 'D8D2C0') text('GAS', -2, -25, 6, 'FFFFFF', 'c', true) end) line({ 398, 146, 398, 88 }, blk, 2) dot(398, 82, 11, 'E9E0C8') text('GAS', 398, 85, 8, 'B8402E', 'c', true)
        local q = math.abs(math.cos(second() * 0.9)) * 0.85 + 0.15 at(304, 84, 0, 1.0, q, function() dot(0, 0, 36, '8E8E8A') dot(0, 0, 34, 'D5D5CE') ring(0, 0, 29, '9A9A94', 1.4) F.blob({ -9, 20, -12, 4, -8, -14, 3, -19, 11, -12, 12, 0, 7, 8, 12, 20 }, '9A9A94') text('1958', 17, 20, 7.6, '6E6E68', 'c', true) for i = 0, 7 do local a = math.pi * 1.15 + i * 0.24 dot(math.cos(a) * 25, math.sin(a) * 25, 1.1, '6E6E68') end end)
        F.stamp(PAD - 2, 72, { size = 58, c = blk, c2 = '9A3A22', c3 = blk }) rect(PAD, 176, 120, 20, blk) grad(PAD, 176, 120, 5, { { 0, 'FFE9A8' }, { 1, 'FFE9A8', 0 } }) for i = 0, 1 do rrect(PAD + 44 + i * 15, 172, 9, 8, 2, blk) end
    end, paper = F.fade('342C22', '16120D'),
}
