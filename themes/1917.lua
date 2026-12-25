-- 1917 (2019): tek uzun çekim gibi akan siper, işaret fişeği, yalnız ağaç, haberci
local _ENV = F.env()
local mud, flare = '6E5E44', 'FFE9A8'
theme {
    font = 'Liberation Mono', data = 'Liberation Sans Narrow', upper = true, radius = 2,
    text = 'ECE6D6', dim = 'A39A84', label = 'D2C294', accent = flare, warn = 'E8A448', crit = 'E86A4E',
    bars = { 'C8AC6A', '9AA88A', 'DCCFAE', '8A7F6E', 'D87A44' }, net = { '9AA88A', 'C8AC6A' },
    names = { system = '8th Battalion', net = 'Field Telephone', io = 'Letter to Col. Mackenzie', proc = '2nd Devons', weather = 'Écoust-Saint-Mein' }, title_h = 26,
    title = function(y, name, note) text(name, PAD, y + 15, 13, 'D2C294', 'l', true) if note then text(note, W - PAD, y + 15, 10.5, 'A39A84', 'r', false, 'Liberation Sans Narrow') end line({ PAD, y + 22, W - PAD, y + 22 }, 'A39A84', 1) for i = 0, 15 do local x = PAD + 6 + i * 24.6 line({ x - 3, y + 19, x + 3, y + 25 }, 'A39A84', 1) line({ x + 3, y + 19, x - 3, y + 25 }, 'A39A84', 1) end end,
    -- kesintisiz tek çizgi: siperde koşan asker
    bar = function(x, y, w, h, pct, c, ghost) line({ x, y + 9, x + w * 0.3, y + 9, x + w * 0.34, y + 7, x + w * 0.66, y + 7, x + w * 0.7, y + 9, x + w, y + 9 }, '5A523F', 2) if ghost > pct then rect(x, y + 9, w * ghost / 100, 1.6, c, 0.45) end local l = w * pct / 100 clip(x, y, l, h + 2, function() line({ x, y + 9, x + w * 0.3, y + 9, x + w * 0.34, y + 7, x + w * 0.66, y + 7, x + w * 0.7, y + 9, x + w, y + 9 }, c, 2.6) end) local X, s = x + math.max(4, l), second() % 2 * 2 - 1 local Y = (l > w * 0.32 and l < w * 0.68) and y - 2 or y dot(X, Y, 1.9, 'ECE6D6') line({ X - 0.6, Y + 2, X - 1.4, Y + 5.4, X - 3 - s, Y + 8 }, 'ECE6D6', 1.5) line({ X - 1.4, Y + 5.4, X + 2 + s, Y + 8 }, 'ECE6D6', 1.5) end,
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '2E3E48' }, { 0.6, 'C89A5A' }, { 1, 'E8C88A' } }) local fx, fy = 330, 38 + second() % 30 * 0.8 glow(fx, fy, 130, flare, 0.95) dot(fx, fy, 4.4, 'FFFFFF') F.flow({ fx, fy, fx - 16, fy + 30, fx - 60, 118 }, flare, 1.4, 0.6) F.city(411, 146, 8, 36, '4A3E34', nil, 12, 26) F.hills(412, 144, 6, 202, '5A4C38', 1, 40)
        F.blob({ 224, 146, 227, 118, 224, 96, 231, 96, 234, 118, 238, 146 }, '2A221A') for i, q in ipairs({ { 204, 88 }, { 214, 70 }, { 232, 62 }, { 250, 74 }, { 258, 92 } }) do F.flow({ 229, 108, (229 + q[1]) / 2, 96, q[1], q[2] }, '2A221A', 2.4) end
        F.blob({ -20, 220, -20, 172, 60, 166, 140, 158, 190, 170, 240, 160, 300, 168, 350, 154, 440, 160, 440, 220 }, mud) F.blob({ -20, 220, -20, 196, 100, 190, 240, 198, 360, 188, 440, 194, 440, 220 }, '3E3426') for i = 0, 4 do local x = 268 + i * 38 line({ x, 164, x + 3, 136 }, '3A3024', 2.4) if i < 4 then for k = 0, 1 do F.flow({ x + 1, 144 + k * 9, x + 19, 150 + k * 9, x + 41, 144 + k * 9 }, '3A3024', 1) end end end
        at(308, 176, 0, 1.35, 1.35, function() local c, s = '1E1912', second() % 2 == 0 and 1 or -1 line({ -2, -18, -11 * s, -8, -19 * s, -5 }, c, 5) line({ 2, -18, 11 * s, -10, 8 * s, 3 }, c, 5) F.blob({ -7, -15, -8, -35, 6, -37, 9, -16 }, c) line({ 5, -32, 15, -24, 21, -31 }, c, 4) line({ -5, -32, -15, -25, -12, -17 }, c, 4) dot(2, -42, 4.8, c) oval(2, -45, 8.4, 2, c) F.wedge(2, -45, 6, math.pi, 2 * math.pi, c) rect(-13, -34, 7, 13, c) end)
        F.stamp(PAD - 2, 72, { size = 56, c = 'F4ECDA', c2 = flare, c3 = 'F0E6CE', upper = true, sub = 'Liberation Mono' })
    end, paper = F.fade('38321F', '1A1710'),
}
