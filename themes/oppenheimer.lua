-- Oppenheimer (2023): atom yörüngeleri, çöldeki kule, ateş dalgaları, fötr ve pipo, siyah-beyaz yarı
local _ENV = F.env()
local org, pale = 'F0762A', 'FFE2A8'
theme {
    font = 'League Spartan', data = 'Liberation Sans', upper = true, radius = 2,
    text = 'F6EDE2', dim = 'AB9A8C', label = 'F2A25E', accent = pale, warn = 'F6B044', crit = 'FF6240',
    bars = { org, 'D5D8DA', 'F2C45A', '8E8680', 'E04E2E' }, net = { 'D5D8DA', org },
    names = { system = 'Trinity', net = 'Fusion', io = 'Fission', proc = 'Los Alamos', weather = 'Near Zero' }, title_h = 27,
    title = F.icon_title(function(x, y) for k = 0, 2 do at(x, y, k * math.pi / 3, 1, 0.38, function() ring(0, 0, 8, org, 1.6) end) end dot(x, y, 2.2, pale) end, 'F6EDE2', { size = 15, dx = 25, rule = '6A4430' }),
    -- zincirleme tepkime
    bar = function(x, y, w, h, pct, c, ghost) local n = w // 9 for i = 0, n - 1 do local X, p, Y = x + 4 + i * 9, (i + 0.5) / n * 100, y + h / 2 + (i % 2 == 0 and -2 or 2) local on = p <= pct if i < n - 1 then line({ X, Y, X + 9, y + h / 2 + (i % 2 == 0 and 2 or -2) }, on and c or '5A4C44', on and 1.4 or 0.8, on and 0.8 or 1) end dot(X, Y, on and 3 or 2.2, (on or p <= ghost) and c or '5A4C44', on and 1 or p <= ghost and 0.5 or 1) if on then dot(X, Y, 1.1, pale) end end end,
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, '120B08') local t, r = second(), random(481) local cx, cy = 306, 108 glow(cx, cy, 170, org, 0.95) for i = 1, 60 do local a, d = r(0, 6.28), r(20, 118) local k = 1 + math.sin(t / 5 + i) * 0.05 dot(cx + math.cos(a) * d * k, cy + math.sin(a) * d * k * 0.86, r(5, 17), ({ org, 'D8421A', 'F8A83A', 'FFD67A' })[i % 4 + 1], 0.5) end dot(cx, cy, 34, pale, 0.9) dot(cx, cy, 22, 'FFFFFF')
        for k = 0, 2 do at(cx, cy, k * math.pi / 3 + 0.2, 1, 0.34, function() ring(0, 0, 104, 'FFF2D8', 1.6, 0.8) local a = t * 0.35 + k * 2 at(math.cos(a) * 104, math.sin(a) * 104, 0, 1, 2.9, function() dot(0, 0, 4, 'FFFFFF') end) end) end
        at(306, 210, 0, 2.05, 2.05, function() F.blob({ -23, 5, -20, -18, -8, -26, 8, -26, 20, -18, 23, 5 }, '120B08') oval(0, -35, 6.4, 8, '120B08') oval(0, -40, 15, 2.8, '120B08', 1, -0.05) F.blob({ -7.4, -40, -6, -49, 0, -47, 7, -50, 8, -40 }, '120B08') line({ 6, -31, 15, -29 }, '120B08', 1.5) rrect(13, -33, 4.6, 6, 1.4, '120B08') F.flow({ 15, -34, 17, -40, 14, -46, 17, -53 }, 'FFF2D8', 1.1, 0.55) end)
        F.veil('120B08', 200, 204, 0.8) F.stamp(PAD - 2, 74, { size = 62, c = 'FFFFFF', c2 = org, c3 = 'EFE3D5', upper = true, sub = 'Liberation Sans' }) at(76, 0, 0, 1, 1, function() for i = 0, 1 do line({ 40 + i * 24, 196, 48 + i * 8, 142 }, 'AB9A8C', 1.6) end for i = 0, 4 do local w1, w2 = 11 - i * 1.5, 11 - (i + 1) * 1.5 line({ 52 - w1, 194 - i * 11, 52 + w2, 183 - i * 11 }, 'AB9A8C', 1) line({ 52 + w1, 194 - i * 11, 52 - w2, 183 - i * 11 }, 'AB9A8C', 1) end dot(52, 137, 8, 'D5D8DA') for i = 0, 3 do line({ 45, 133 + i * 3, 59, 135 + i * 2 }, '4A403A', 0.8) end end)
    end, paper = F.fade('301F17', '120C09'),
}
