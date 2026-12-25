-- The Big Lebowski (1998): bowling pisti, neon yıldızlar, bornozlu adam, halı deseni, beyaz kokteyl
local _ENV = F.env()
local org, teal, pink, brown, cream = 'F08A3A', '3EB0A8', 'E85A7A', '4A2A1E', 'FBF0DC'
theme {
    font = 'League Spartan', data = 'Quicksand', radius = 8,
    text = 'FBF2E2', dim = 'C2A48E', label = 'FFC27A', accent = '8AF0E0', warn = 'FFB24A', crit = 'FF6E60',
    bars = { org, teal, pink, 'A08A78', 'F6D05A' }, net = { teal, org },
    names = { system = 'The Dude Abides', net = 'Answering Machine', io = 'The Rug', proc = 'League Play', weather = 'Los Angeles, Far Out' },
    core = function(i) return 'Lane ' .. i end, title_h = 27,
    title = F.icon_title(function(x, y, i) dot(x, y, 8.4, ({ teal, pink, org })[i % 3 + 1]) dot(x - 1, y - 3, 1.4, brown) dot(x + 3, y - 2, 1.4, brown) dot(x + 1, y + 1.4, 1.4, brown) end, 'FBF2E2', { size = 16, dx = 25, rule = '8E5A3E' }),
    -- pist ve yuvarlanan top, sonda lobutlar
    bar = function(x, y, w, h, pct, c, ghost) rrect(x, y + 2, w, h - 4, 3, '6E4630') rect(x, y + 5.3, w, 0.7, 'A87A54') if ghost > pct then rrect(x, y + 2, w * ghost / 100, h - 4, 3, c, 0.35) end local l = math.max(9, w * pct / 100) rrect(x, y + 2, l, h - 4, 3, c) dot(x + l - 4, y + 5.6, 5, brown) dot(x + l - 4, y + 5.6, 4.2, cream) dot(x + l - 5, y + 4, 0.8, brown) dot(x + l - 3, y + 4, 0.8, brown) dot(x + l - 4, y + 6, 0.8, brown) if l < w - 12 then for i = 0, 2 do local X = x + w - 3 - i * 3.4 oval(X, y + 6.6, 1.3, 2.6, cream) dot(X, y + 3, 1, cream) end end end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '2A1E4A' }, { 1, '7A3E5E' } }) local t = second() for i, q in ipairs({ { 200, 34, 15, org }, { 250, 60, 11, teal }, { 304, 28, 17, pink }, { 360, 58, 13, 'F6D05A' }, { 404, 26, 14, teal } }) do local on = (t + i) % 5 ~= 0 F.star(q[1], q[2], q[3], q[4], on and 1 or 0.4, 8, 0.38) dot(q[1], q[2], q[3] * 0.22, cream) glow(q[1], q[2], q[3] * 2, q[4], on and 0.6 or 0.1) end
        rect(170, 88, 250, 26, '1A1030') for i = 0, 5 do rect(174 + i * 41, 91, 37, 20, 'F6E3C0') for k = 0, 3 do at(182 + i * 41 + k * 7, 111, 0, 0.62, 0.62, function() F.blob({ -4, 0, -5.4, -10, -2, -17, -3, -23, 0, -26, 3, -23, 2, -17, 5.4, -10, 4, 0 }, 'FFFFFF') rect(-2.6, -19, 5.2, 1.8, 'D8342A') end) end end poly({ 174, 114, 416, 114, 470, 204, 110, 204 }, 'D89A5A') for i = 0, 12 do line({ 174 + i * 20.2, 114, 110 + i * 30, 204 }, i % 2 == 0 and 'A86E3A' or 'C2864A', i % 2 == 0 and 2 or 1) end for i = 0, 4 do poly({ 262 + i * 16, 150 - math.abs(i - 2) * 5, 266 + i * 16, 158 - math.abs(i - 2) * 5, 258 + i * 16, 158 - math.abs(i - 2) * 5 }, brown) end
        at(324, 200, 0, 1.72, 1.72, function() line({ -4, -16, -6, 0 }, 'E3B48E', 5) line({ 4, -16, 6, 0 }, 'E3B48E', 5) rect(-9, -20, 18, 11, '8EA8B0') F.blob({ -13, -6, -11, -36, 0, -41, 11, -36, 13, -6, 5, -6, 4, -32, -4, -32, -5, -6 }, 'C8B48E') rect(-4.4, -36, 8.8, 18, 'FFFFFF') line({ -11, -35, -16, -22, -12, -14 }, 'C8B48E', 5) line({ 11, -35, 18, -28, 22, -34 }, 'C8B48E', 5) F.blob({ -7.4, -36, -8, -48, 0, -54, 8, -48, 7.4, -36, 4, -40, -4, -40 }, '8E5E34') oval(0, -45, 5, 6, 'E8BE98') F.blob({ -5, -43, 0, -45, 5, -43, 3, -36, -3, -36 }, 'A87444') rrect(-5.4, -48, 4.8, 3.4, 1.2, brown) rrect(0.6, -48, 4.8, 3.4, 1.2, brown) rect(19, -40, 7, 9, 'F6EAD6') rect(19, -40, 7, 3, 'FFFFFF') end) local b = t % 12 / 12 dot(246 + b * 24, 194 - b * 76, 13 - b * 9, teal)
        F.stamp(PAD - 2, 72, { size = 60, c = cream, c2 = 'FFC27A', c3 = 'F6E3D8' }) rrect(PAD, 156, 108, 38, 2, 'A8342E') F.frame(PAD + 3, 159, 102, 32, 1, 'F6D9A0', 1.4) for i = 0, 4 do F.star(PAD + 18 + i * 18, 175, 8, i % 2 == 0 and 'F6D9A0' or teal, 1, 8, 0.5) dot(PAD + 18 + i * 18, 175, 2.4, brown) end for i = 0, 17 do line({ PAD - 5, 158 + i * 2, PAD, 158 + i * 2 }, 'F6D9A0', 0.8) line({ PAD + 108, 158 + i * 2, PAD + 113, 158 + i * 2 }, 'F6D9A0', 0.8) end
    end, paper = F.fade('4A2A22', '22120E'),
}
