-- The Father (2020): sonsuz kapılar, kayıp kol saati, dökülen yapraklar, yarım yüz büstü
local _ENV = F.env()
local blue, warm, leaf = '4E7488', 'E8B880', '7E9A6A'
theme {
    font = 'Lato Light', data = 'Lato', radius = 4,
    text = '2A3A42', dim = '788A90', label = '3A6A80', accent = 'B0521E', warn = 'A86400', crit = 'BE3A22',
    bars = { '4E8298', 'D8904A', leaf, '93A0A4', 'C8603A' }, net = { '4E8298', 'D8904A' },
    names = { system = 'The Flat', net = 'Who Was That?', io = 'Where Is My Watch', proc = 'Familiar Strangers', weather = 'Losing My Leaves' }, title_h = 27,
    title = function(y, name, note) rect(PAD, y + 1, 13, 21, 'C9D6D8') poly({ PAD, y + 1, PAD + 8, y + 4, PAD + 8, y + 25, PAD, y + 22 }, blue) dot(PAD + 6, y + 14, 1, warm) text(name, PAD + 22, y + 17, 18, '2A3A42', 'l') if note then text(note, W - PAD, y + 16.5, 10.5, '788A90', 'r', false, 'Lato') end end,
    -- parçaları eksilen çizgi
    bar = function(x, y, w, h, pct, c, ghost) local r = random(math.floor(x + y * 5)) for i = 0, w // 5 - 1 do local p, g = (i + 0.5) / (w // 5) * 100, r() local on = p <= pct if on then local fade = p / math.max(pct, 1) rect(x + i * 5, y + 1.6 + (g > 0.8 and fade > 0.6 and 2 or 0), 4.4, h - 3.2 - (g > 0.7 and 3 or 0), c, 1 - fade * 0.35) else rect(x + i * 5, y + 4, 4.4, 3, p <= ghost and c or 'C3CFD0', p <= ghost and 0.45 or g > 0.25 and 1 or 0.4) end end end,
    clip = true, header_h = 202,
    header = function()
        rect(0, 0, W, 202, 'B9CCD0') local C = { '4E7488', '7A9AA4', 'A9BFC2', 'C9D6D2', 'E8D2AC' } for i = 0, 4 do local k = 0.62 ^ i local w_, h_ = 210 * k, 190 * k local x, b = 302 - w_ / 2, 100 + 102 * k rect(x, b - h_, w_, h_, C[i + 1]) F.frame(x, b - h_, w_, h_, 0, 'F2F4F0', 3.4 * k + 0.6) poly({ x, b, x + w_, b, x + w_ * 0.81, 100 + 102 * k * 0.62, x + w_ * 0.19, 100 + 102 * k * 0.62 }, i % 2 == 0 and 'C08E5E' or 'A87848') poly({ x, b - h_, x - 24 * k, b - h_ + 10 * k, x - 24 * k, b + 10 * k, x, b }, 'E3E9E6') end F.man(302, 117, 0.62, '3A4A52', { coat = true })
        at(376, 184, 0, 1, 1, function() rect(-20, 0, 40, 18, 'F2F4F0') F.blob({ -18, 0, -14, -14, -5, -20, -5, -30, 6, -30, 6, -20, 16, -14, 18, 0 }, 'F2F4F0') F.blob({ -11, -34, -10, -50, 0, -56, 11, -50, 11, -34, 4, -26, -5, -26 }, 'F2F4F0') local r = random(531) for i = 1, 24 do rect(r(1, 14), r(-58, -30), r(2, 5), r(2, 5), 'A9BFC2') end end)
        local t, r = second(), random(532) for i = 1, 12 do local x, y = (r(170, 420) + math.sin(t / 5 + i) * 10), (r(0, 200) + t * r(1, 3)) % 200 F.blob({ x - 5, y, x, y - 3, x + 5, y, x, y + 3 }, i % 3 == 0 and warm or leaf, 0.9) end
        F.veil('C6D6D8', 200, 202, 0.95) F.stamp(PAD - 2, 72, { size = 62, bold = false, c = '20323A', c2 = 'B0521E', c3 = '20323A', sub = 'Lato' }) at(58, 172, 0.2, 1, 1, function() rect(-9, -28, 18, 58, 'A87848') rrect(-18, -17, 36, 36, 18, '93A0A4') dot(0, 1, 15, 'FFFFFF') for i = 0, 11 do local a = i * math.pi / 6 if i ~= 2 and i ~= 7 then dot(math.cos(a) * 12, 1 + math.sin(a) * 12, 1, '2A3A42') end end local a = second() / 60 * 6.283 - 1.571 line({ 0, 1, math.cos(a) * 11, 1 + math.sin(a) * 11 }, 'B0521E', 1) end)
    end, paper = F.fade('F4F6F3', 'DFE8E7'),
}
