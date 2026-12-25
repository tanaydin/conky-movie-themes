-- Harry Potter and the Deathly Hallows: Part 2 (2011): kuşatılmış şato, kırmızı-yeşil büyü çarpışması, kalkan, anka
local _ENV = F.env()
local red, green, gold, blk = 'FF4A32', '4AF07E', 'E8C26A', '0C1016'
local function bolt(x1, y1, x2, y2, c, seed) local r, p = random(seed), { x1, y1 } for i = 1, 7 do local k = i / 8 p[#p + 1] = x1 + (x2 - x1) * k + r(-4, 4) p[#p + 1] = y1 + (y2 - y1) * k + r(-9, 9) end p[#p + 1] = x2 p[#p + 1] = y2 line(p, c, 7, 0.35) line(p, c, 3.4) line(p, 'FFFFFF', 1.2) end
theme {
    font = 'P052', data = 'Lato', radius = 5,
    text = 'EEF0EC', dim = '94A0A8', label = gold, accent = 'FFE3A0', warn = 'F0A648', crit = 'FF6A54',
    bars = { red, green, gold, '8A95A2', '7AB4E8' }, net = { '7AB4E8', red },
    names = { system = 'The Castle Wards', net = 'Owl Post', io = 'The Vault, Lestrange', proc = 'The Order', weather = 'Over the Black Lake' }, title_h = 28,
    title = F.icon_title(function(x, y) line({ x, y - 8, x, y + 7 }, gold, 1.2) line({ x, y - 9, x - 9, y + 7, x + 9, y + 7, x, y - 9 }, gold, 1.4) ring(x, y + 2, 4.6, gold, 1.2) end, 'EEF0EC', { size = 17, dx = 26, rule = '5E5A48' }),
    -- iki asadan gelen büyü
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + 5, w, 1, '3A434E') if ghost > pct then rect(x, y + 4.4, w * ghost / 100, 2.2, c, 0.4) end local l = w * pct / 100 if l > 6 then local r, p = random(math.floor(second() + y + x)), { x, y + 5.5 } for i = 1, l // 9 do p[#p + 1] = x + i * 9 p[#p + 1] = y + 5.5 + r(-3, 3) end p[#p + 1] = x + l p[#p + 1] = y + 5.5 line(p, c, 3.4, 0.5) line(p, 'FFFFFF', 1.1) end glow(x + l, y + 5.5, 11, c, 1) dot(x + l, y + 5.5, 2.4, 'FFFFFF') end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '0E1620' }, { 0.7, '3E5668' }, { 1, '7E8E8A' } }) local t = second() at(300, 150, 0, 1, 1, function() for i = 0, 4 do ring(0, 0, 122 + i * 3, 'A8D8FF', 1, 0.5 - i * 0.09, math.pi, 2 * math.pi) end end) for i, q in ipairs({ { 214, 60 }, { 372, 46 }, { 300, 24 } }) do F.flame(q[1], q[2] + t % 4 * 2, 0.8) end
        F.blob({ 180, 210, 200, 160, 250, 146, 350, 146, 404, 160, 424, 210 }, blk) for i, q in ipairs({ { 224, 56, 15 }, { 246, 84, 22 }, { 276, 66, 18 }, { 300, 112, 21 }, { 328, 74, 18 }, { 352, 92, 20 }, { 378, 58, 14 } }) do local x, h_, w_ = q[1], q[2], q[3] rect(x - w_ / 2, 156 - h_, w_, h_, blk) poly({ x - w_ / 2 - 3, 157 - h_, x, 128 - h_, x + w_ / 2 + 3, 157 - h_ }, blk) for k = 0, h_ // 20 - 1 do rect(x - 2, 164 - h_ + k * 18, 4, 7, (i + k) % 3 == 0 and 'FF9A3A' or 'FFE3A0', 0.9) end end rect(224, 122, 156, 40, blk) for i = 0, 8 do rrect(232 + i * 16.4, 132, 7, 16, 3.4, i % 4 == 1 and 'FF9A3A' or 'FFE3A0', 0.85) end for i = 0, 2 do F.flame(238 + i * 58, 124, 0.8) end
        rect(0, 184, W, 20, blk) at(206, 200, 0, 1.2, 1.2, function() F.man(0, 0, 1, '05070A', { coat = true, arm = { 16, -28 } }) end) at(400, 200, 0, 1.2, 1.2, function() F.man(0, 0, 1.1, '05070A', { dress = true, arm = { -16, -31 } }) end) bolt(228, 166, 304, 170, red, t + 1) bolt(304, 170, 378, 162, green, t + 9) glow(304, 170, 44, 'FFFFFF', 0.95) dot(304, 170, 5, 'FFFFFF') local r = random(t + 751) for i = 1, 16 do local a, d = r(0, 6.28), r(8, 32) dot(304 + math.cos(a) * d, 170 + math.sin(a) * d, 1.4, i % 2 == 0 and gold or 'FFFFFF') end
        F.veil('16222E', 186, 184, 0.75) F.stamp(PAD - 2, 72, { size = 60, c = 'F6F4EA', c2 = gold, c3 = 'DCE4E6' }) at(52, 172, 0, 1.15, 1.15, function() line({ -17, 15, 0, -16, 17, 15, -17, 15 }, gold, 2) ring(0, 5, 9.6, gold, 1.8) line({ 0, -15, 0, 15 }, gold, 1.8) end)
    end, paper = F.fade('232C36', '0E1218'),
}
