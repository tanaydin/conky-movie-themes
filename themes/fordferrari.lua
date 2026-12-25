-- Ford v Ferrari (2019): Le Mans pisti, 7 ve 21 numara, takometre, damalı bayrak, gün batımı
local _ENV = F.env()
local ford, ferr, org, blk = '5AB0E8', 'E02A24', 'F8983A', '14161C'
theme {
    font = 'League Spartan', data = 'Liberation Sans Narrow', upper = true, radius = 4,
    text = 'F6F2EA', dim = 'A09CA0', label = '8ACBF4', accent = 'FFC87A', warn = 'FFA63C', crit = 'FF5448',
    bars = { ford, ferr, org, '8E929C', 'F8D85A' }, net = { ford, ferr },
    names = { system = '7,000 RPM', net = 'Pit Wall Radio', io = 'Fuel & Brakes', proc = 'The Starting Grid', weather = 'Le Mans, Hour 23' },
    core = function(i) return 'Gear ' .. i end, title_h = 27,
    title = function(y, name, note, i) for j = 0, 2 do for k = 0, 3 do rect(PAD + k * 5, y + 3 + j * 5, 5, 5, (j + k) % 2 == 0 and 'F6F2EA' or blk) end end text(name, PAD + 28, y + 16, 15.5, 'F6F2EA', 'l', true) if note then text(note, W - PAD, y + 15, 11, 'A09CA0', 'r', false, 'Liberation Sans Narrow') end poly({ PAD + 28, y + 21, W - PAD, y + 21, W - PAD - 5, y + 24, PAD + 28, y + 24 }, i % 2 == 1 and ford or ferr) end,
    -- iki yarış arabası: dolu değer ve gölge rakip
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + h - 1.6, w, 1.4, '4A4C54') for i = 0, w // 12 do rect(x + i * 12, y + h - 1.6, 6, 1.4, '7A7C84') end if ghost > pct then rect(x, y + h - 2.4, w * ghost / 100, 2.2, c, 0.4) end local l = math.max(17, w * pct / 100) grad(x, y + 4, l - 12, 3.4, { { 0, c, 0 }, { 1, c } }, true) F.car(x + l - 9, y + h - 0.8, 0.185, c, 'race') end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '3E4A72' }, { 0.6, 'F08A4A' }, { 1, 'FFD28A' } }) dot(228, 104, 24, 'FFF2C8') glow(228, 104, 100, 'FFE3A0', 0.8) rect(258, 56, 170, 50, blk) poly({ 250, 56, 430, 40, 430, 50, 258, 62 }, '2A2C36') local r, t = random(951), second() for i = 1, 120 do dot(r(264, 420), r(68, 100), 1.9, ({ 'F6F2EA', ferr, ford, 'F8D85A' })[i % 4 + 1]) end rect(258, 104, 170, 10, 'F6F2EA') for i = 0, 5 do text(i % 2 == 0 and 'DUNLOP' or '24H', 274 + i * 30, 112, 6.4, i % 2 == 0 and blk or ferr, 'c', true) end
        F.hills(952, 114, 4, 130, '3E4A3A', 1, 50, true) rect(0, 122, W, 82, '3A3C44') poly({ 171, 122, 420, 122, 420, 128, 171, 131 }, 'E9E4DA') for i = 0, 22 do if i > 8 and i % 2 == 0 then poly({ i * 19, 122, i * 19 + 19, 122, i * 19 + 19, 129, i * 19, 132 }, ferr) end end for i = 0, 7 do rect((i * 64 - t * 9) % 500 - 50, 166, 36, 3, 'F6F2EA', 0.8) end
        for i, q in ipairs({ { 334, 160, 1.02, ferr, '21', 'F8D85A' }, { 282, 194, 1.42, ford, '7', org } }) do local x = q[1] + math.sin(t / 3 + i * 2) * 6 for k = 0, 3 do line({ x - 58 * q[3], q[2] - 8 - k * 7, x - 86 * q[3] - k * 8, q[2] - 8 - k * 7 }, 'FFFFFF', 1.6, 0.6) end F.car(x, q[2], q[3], q[4], 'race', { dark = blk }) at(x, q[2], 0, q[3], q[3], function() rect(-44, -13, 90, 2.4, q[6]) dot(-22, -12, 6, 'FFFFFF') text(q[5], -22, -9, 8, blk, 'c', true) end) end
        F.veil('6E5A6A', 180, 122, 0.5) F.stamp(PAD - 2, 72, { size = 62, c = 'FFFFFF', c2 = 'FFE08A', c3 = 'FFF2E4', upper = true, sub = 'Liberation Sans Narrow' }) local cx, cy = 48, 178 dot(cx, cy, 23, blk) ring(cx, cy, 23, 'D5D8DE', 2) for i = 0, 8 do local a = 2.4 + i * 0.58 line({ cx + math.cos(a) * 17, cy + math.sin(a) * 17, cx + math.cos(a) * 21, cy + math.sin(a) * 21 }, i > 6 and ferr or 'F6F2EA', 1.6) end local a = 2.4 + math.min(100, num('cpu cpu0')) / 100 * 4.64 line({ cx, cy, cx + math.cos(a) * 16, cy + math.sin(a) * 16 }, ferr, 2.2) dot(cx, cy, 3, 'D5D8DE')
    end, paper = F.fade('272932', '0F1015'),
}
