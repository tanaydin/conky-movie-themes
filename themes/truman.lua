-- The Truman Show (1998): kubbe gökyüzü, ufka dayanan merdiven, yelkenli, gizli kamera vinyeti
local _ENV = F.env()
local blue, red = '2E86C8', 'E0463A'
theme {
    font = 'Ubuntu', data = 'Lato', radius = 12,
    text = '20405E', dim = '6A8AA4', label = '1E72B0', accent = 'D0382C', warn = 'A86400', crit = 'CC2A20',
    bars = { blue, red, 'F0AE2A', '7E94A8', '4EA872' }, net = { blue, red },
    names = { system = 'Seahaven Control Room', net = 'Live, 24 Hours a Day', io = 'Day 10,909', proc = 'Cast and Crew', weather = 'Cue the Sun' },
    core = function(i) return 'Cam ' .. i end, title_h = 27,
    title = function(y, name, note) rrect(PAD, y + 3, 32, 15, 3, red) dot(PAD + 7, y + 10.5, 2.6, 'FFFFFF', second() % 2 == 0 and 1 or 0.4) text('LIVE', PAD + 12, y + 14, 8.6, 'FFFFFF', 'l', true) text(name, PAD + 40, y + 16, 15, '20405E', 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, '6A8AA4', 'r', false, 'Lato') end end,
    bar = F.tube({ h = 8, r = 4, track = 'C9DEEC', over = function(x, y, w, h, c) for i = 0, w // 10 do rect(x + i * 10 + 7, y, 1.3, h, 'FFFFFF', 0.45) end end, tip = function(x, y, c) dot(x, y, 5.4, 'FFFFFF') ring(x, y, 5, c, 2) dot(x, y, 1.8, '20405E') end }),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '4AA2E4' }, { 1, 'D3EEFA' } }) for i, q in ipairs({ { 214, 34, 0.8 }, { 370, 58, 0.9 }, { 240, 96, 0.7 }, { 110, 146, 0.9 } }) do F.cloud(q[1], q[2], q[3], 'FFFFFF', 0.85) end for i = 1, 5 do line({ 180 + i * 48, 0, 180 + i * 48, 160 }, '3A8ECC', 0.6, 0.35) end for i = 1, 3 do line({ 160, i * 42, W, i * 42 }, '3A8ECC', 0.6, 0.35) end
        for i = 0, 8 do rect(302 + i * 9, 154 - i * 8, 110, 9, i % 2 == 0 and 'A9D6EE' or '9ACCE8') end rect(376, 38, 30, 45, '123A5E') rect(373, 35, 36, 3, '6EB0D8') poly({ 376, 38, 390, 44, 390, 88, 376, 83 }, '7CBCE0') F.man(360, 103, 0.95, '2A3A4E', { arm = { 14, -30 } })
        rect(0, 160, W, 44, '2E86B8') for i = 0, 3 do local o = (second() / 2 + i * 9) % 26 for k = -1, 16 do curve(k * 26 + o, 165 + i * 10, k * 26 + 8 + o, 160 + i * 10, k * 26 + 17 + o, 160 + i * 10, k * 26 + 26 + o, 165 + i * 10, 'BFE6F6', 1.3, 0.7) end end at(236, 172, math.sin(second()) * 0.03, 1.1, 1.1, function() poly({ -30, 0, 32, 0, 22, 13, -22, 13 }, 'FFFFFF') rect(-30, 0, 62, 3, red) rect(-1, -62, 2.4, 62, '8E6A4A') poly({ 3, -60, 3, -6, 31, -6 }, 'FFFFFF') poly({ -3, -52, -3, -6, -24, -6 }, 'F2F0E4') text('139', 13, -14, 9, '20405E', 'c', true) end)
        F.stamp(PAD - 2, 72, { size = 58, c = 'FFFFFF', c2 = 'FFF08A', c3 = '103A5E', tail = ', and good night' }) for _, q in ipairs({ { 0, 0, 1, 1 }, { W, 0, -1, 1 }, { 0, 204, 1, -1 }, { W, 204, -1, -1 } }) do line({ q[1] + q[3] * 8, q[2] + q[4] * 22, q[1] + q[3] * 8, q[2] + q[4] * 8, q[1] + q[3] * 22, q[2] + q[4] * 8 }, 'FFFFFF', 2, 0.9) end
    end, paper = F.fade('F6FBFE', 'DCEDF7'),
}
