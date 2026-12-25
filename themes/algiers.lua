-- The Battle of Algiers (1966): kasbahın beyaz basamaklı evleri, çarşaflı kadınlar, sepet, kalabalık, bayrak, telsiz
local _ENV = F.env()
local wht, blk, grey, green, red = 'EFEFEA', '101112', '85898A', '4E9A62', 'D0382E'
theme {
    font = 'Liberation Sans', data = 'Liberation Sans', upper = true, radius = 0,
    text = wht, dim = '989C9C', label = 'B4DCBC', accent = 'F0EAC8', warn = 'DCA452', crit = 'EE5A4A',
    bars = { wht, green, 'A9ADAC', '72767A', red }, net = { green, wht },
    names = { system = 'La Casbah', net = 'Communiqué No. 1', io = 'Checkpoint', proc = 'The Pyramid', weather = 'Algiers, 1957' },
    core = function(i) return 'Cell ' .. i end, title_h = 26,
    title = function(y, name, note) rect(PAD, y + 3, 9, 16, green) rect(PAD + 9, y + 3, 9, 16, wht) ring(PAD + 9, y + 11, 3.6, red, 1.4, 1, 0.8, 5.5) F.star(PAD + 11, y + 11, 2, red, 1) text(name, PAD + 27, y + 16, 14, wht, 'l', true) if note then text(note, W - PAD, y + 15, 9.5, '989C9C', 'r') end rect(PAD + 27, y + 21.4, F.INNER - 27, 1.4, grey) end,
    -- örgüt şeması: üçgenler
    bar = F.cells(9, function(x, y, h, c, a, i) if i % 2 == 0 then poly({ x, y + h - 0.4, x + 4.2, y + 0.6, x + 8.4, y + h - 0.4 }, c, a) else poly({ x, y + 0.6, x + 8.4, y + 0.6, x + 4.2, y + h - 0.4 }, c, a) end end, '37393B'),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '6E7476' }, { 1, 'D3D5D0' } }) local r = random(1301) for j = 0, 5 do for i = 0, 8 - j % 2 do local x, y, w_ = 172 + i * 30 + j % 2 * 14 + r(-3, 3), 40 + j * 22 + math.abs(i - 5) * 5, r(26, 36) rect(x, y, w_, 170, ({ 'EFEFEA', 'DADBD5', 'C5C7C3' })[(i + j) % 3 + 1]) rect(x, y, w_, 1.6, '9EA2A0') if (i + j) % 2 == 0 then rrect(x + 8, y + 7, 6, 10, 3, '4A4E50') else rect(x + 6, y + 8, 5, 5, '5E6264') rect(x + 16, y + 8, 5, 5, '5E6264') end end end at(370, 48, 0, 1, 1, function() rect(-8, -34, 16, 60, wht) rect(-11, -36, 22, 4, 'C5C7C3') rrect(-3, -26, 6, 11, 3, '4A4E50') rect(-5, -46, 10, 10, wht) F.wedge(0, -46, 6, math.pi, 2 * math.pi, 'C5C7C3') end)
        poly({ 266, 118, 324, 118, 380, 204, 210, 204 }, 'A9ADAC') for i = 0, 7 do local k = i / 7 rect(266 - k * 52, 120 + i * 11, 58 + k * 104, 3, 'E3E4DF') rect(266 - k * 52, 123 + i * 11, 58 + k * 104, 2, '74787A') end
        for i, q in ipairs({ { 252, 192, 1.5, true }, { 300, 198, 1.7, true }, { 348, 192, 1.45, false } }) do at(q[1], q[2], 0, q[3], q[3], function() if q[4] then F.blob({ -11, 2, -10, -20, -7, -36, 0, -43, 7, -36, 10, -20, 11, 2 }, 'FBFBF6') F.flow({ -2, -30, -6, -14, -5, 0 }, 'B9BCB8', 1.2) rect(-4.4, -38.6, 8.8, 3.6, 'C89A78') dot(-2, -37, 0.9, blk) dot(2, -37, 0.9, blk) if i == 2 then line({ 7, -26, 13, -16 }, 'FBFBF6', 3) F.blob({ 6, -15, 21, -15, 18, -4, 9, -4 }, 'A8804A') F.flow({ 8, -15, 13.6, -24, 19, -15 }, 'A8804A', 1.6) end else F.man(0, 0, 1.08, blk, { coat = true }) dot(0, -38, 4.8, 'C89A78') F.blob({ -5.4, -37, -5, -44, 1, -46, 5.6, -43, 5.4, -37, 0, -41 }, blk) end end) end
        local w_ = math.sin(second()) * 2 rect(212, 20, 2, 60, blk) rect(214, 21, 15, 23 + w_ * 0.3, green) rect(229, 21, 15, 23 + w_ * 0.3, 'FFFFFF') ring(229, 33, 5, red, 1.8, 1, 0.8, 5.5) F.star(232, 33, 2.8, red, 1)
        F.veil('2E3132', 190, 204, 0.88) F.stamp(PAD - 2, 72, { size = 58, c = 'FFFFFF', c2 = '8ED0A0', c3 = 'E3E5E2', upper = true }) at(66, 176, 0, 1, 1, function() for j = 0, 2 do for i = 0, 2 ^ j - 1 do local x = (i - (2 ^ j - 1) / 2) * 72 / 2 ^ j local y = -18 + j * 17 if j < 2 then for s = -1, 1, 2 do line({ x, y, x + s * 72 / 2 ^ (j + 2), y + 17 }, '989C9C', 1) end end poly({ x, y - 6, x + 6, y + 5, x - 6, y + 5 }, (second() // 3) % 7 == 2 ^ j - 1 + i and red or wht) end end end)
    end, paper = F.fade('282A2B', '0F1011'),
}
