-- Klaus (2019): kar altında sivri evler, ren geyiği kızağı, mektup, ahşap oyuncaklar, fener
local _ENV = F.env()
local red, gold, night = 'D8483A', 'FFC45E', '1E2C4A'
theme {
    font = 'Quicksand', data = 'Lato', radius = 11,
    text = 'F6F1E6', dim = '9EB0CC', label = gold, accent = 'FFDB92', warn = 'FFB04A', crit = 'FF7E6A',
    bars = { red, gold, '7EC0D8', '96A2BC', 'F0924A' }, net = { '7EC0D8', red },
    names = { system = 'Smeerensburg Post', net = 'Letters to Mr. Klaus', io = 'The Toy Barn', proc = 'Little Helpers', weather = 'Beyond the Arctic Circle' }, title_h = 27,
    title = F.icon_title(function(x, y) rect(x - 9, y - 6, 18, 13, 'F6F1E6') line({ x - 9, y - 6, x, y + 1.6, x + 9, y - 6 }, '9EB0CC', 1.2) dot(x, y + 1.4, 2.6, red) end, 'F6F1E6', { size = 16, dx = 26, rule = '4E6490' }),
    -- şeker baston
    bar = function(x, y, w, h, pct, c, ghost) rrect(x, y + 2, w, h - 4, 3.5, '34466E') if ghost > pct then rrect(x, y + 2, w * ghost / 100, h - 4, 3.5, c, 0.35) end local l = w * pct / 100 if l > 3 then rrect(x, y + 2, l, h - 4, 3.5, 'F6F1E6') clip(x, y + 2, l, h - 4, function() for i = 0, l // 10 + 1 do poly({ x + i * 10 - 4, y + h, x + i * 10 + 1, y + h, x + i * 10 + 6, y, x + i * 10 + 1, y }, c) end end) end end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '16203E' }, { 1, '6E88B4' } }) F.stars(631, 50, 0, 0, W, 110, 'FFFFFF') glow(330, 58, 70, 'F6F1E6', 0.6) dot(330, 58, 27, 'F6F1E6') at(312, 52, -0.18, 0.62, 0.62, function() local c = '14182E' for i = 0, 2 do at(56 - i * 34 + 26, -4 + i * 5, 0, 0.8, 0.8, function() F.blob({ -14, -10, -13, -20, 8, -20, 12, -12, 0, -8 }, c) line({ 9, -17, 15, -30 }, c, 4) oval(18, -32, 6, 3, c, 1, 0.2) line({ 14, -33, 9, -44, 13, -49 }, c, 1.6) line({ 12, -39, 18, -45 }, c, 1.6) line({ -10, -10, -18, 0 }, c, 2.4) line({ 8, -10, 16, -2 }, c, 2.4) end) end line({ 60, -14, -24, 6 }, c, 1) F.blob({ -58, -4, -52, 12, -20, 12, -16, -2, -26, -4 }, c) F.flow({ -62, 18, -20, 18, -10, 10 }, c, 2.4) F.blob({ -50, -4, -48, -28, -38, -34, -30, -26, -28, -4 }, c) dot(-38, -38, 7, c) end)
        for i, q in ipairs({ { 178, 34, 60 }, { 218, 40, 84 }, { 266, 34, 66 }, { 306, 44, 92 }, { 358, 36, 70 }, { 392, 40, 88 } }) do local x, w_, h_ = q[1], q[2], q[3] rect(x, 190 - h_, w_, h_, ({ '3A3E5A', '4E4460', '34405E' })[i % 3 + 1]) poly({ x - 6, 192 - h_, x + w_ / 2, 152 - h_, x + w_ + 6, 192 - h_ }, '262C48') poly({ x - 7, 191 - h_, x + w_ / 2, 150 - h_, x + w_ + 7, 191 - h_, x + w_ / 2, 159 - h_ }, 'EAF0FA') for k = 0, h_ // 30 - 1 do rrect(x + w_ / 2 - 5, 200 - h_ + k * 27, 10, 15, 5, (i + k) % 3 == 0 and '1E2440' or gold) end end
        F.blob({ -10, 214, -10, 186, 90, 180, 220, 188, 330, 182, 430, 186, 430, 214 }, 'F2F6FC') F.man(284, 200, 0.9, red, { coat = true }) F.man(252, 201, 0.55, '3E8EA8') F.veil('1E2A4C', 180, 180, 0.6) F.stamp(PAD - 2, 72, { size = 58, c = 'FFFFFF', c2 = gold, c3 = 'E6ECF8' }) at(50, 188, 0, 1, 1, function() F.horse(0, 0, 0.62, 'C88A52') F.flow({ -28, 4, 0, 9, 28, 4 }, red, 3.4) end) at(108, 192, 0, 1, 1, function() rrect(-11, -36, 22, 36, 4, '3A2E2A') rect(-8, -32, 16, 27, gold) F.flame(0, -8, 0.7) line({ -6, -38, 0, -46, 6, -38 }, '3A2E2A', 1.8) end)
    end, paper = F.fade('263658', '111A30'), overlay = function() F.snow(70, 'FFFFFF', 0.85, 0, 204, 632) end,
}
