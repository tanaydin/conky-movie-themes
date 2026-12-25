-- The Wages of Fear (1953): nitrogliserin yüklü kamyon, uçurum kenarında çürük platform, petrol yangını, ter
local _ENV = F.env()
local org, bone, oil, blk = 'F08A3A', 'EFE5CC', '3A3A34', '15130F'
theme {
    font = 'Liberation Sans Narrow', data = 'Lato', upper = true, radius = 2,
    text = bone, dim = 'A89C84', label = 'F2C47E', accent = 'FFDC9A', warn = 'F0A23A', crit = 'F55E3E',
    bars = { org, 'B9BFA6', 'E3CC98', '8A816E', 'E5482E' }, net = { 'B9BFA6', org },
    names = { system = 'Las Piedras', net = 'Radio Tanger', io = 'Nitroglycerine', proc = 'Four Drivers', weather = '300 Miles, No Wind' },
    core = function(i) return 'Truck ' .. i end, title_h = 27,
    title = function(y, name, note) for i = 0, 5 do poly({ PAD + i * 8, y + 3, PAD + i * 8 + 4, y + 3, PAD + i * 8 - 2, y + 18, PAD + i * 8 - 6, y + 18 }, i % 2 == 0 and org or bone) end text(name, PAD + 52, y + 16.4, 17, bone, 'l', true) if note then text(note, W - PAD, y + 15.4, 10, 'A89C84', 'r', false, 'Lato') end rect(PAD - 5, y + 21, F.INNER + 5, 1.4, org) end,
    -- terazi gibi titreyen sıvı
    bar = function(x, y, w, h, pct, c, ghost) rrect(x, y + 0.6, w, h - 1.2, 4, '3E392E') if ghost > pct then rrect(x, y + 0.6, w * ghost / 100, h - 1.2, 4, c, 0.35) end local l, t = w * pct / 100, second() if l > 6 then local p = { x + 2, y + h - 2 } for i = 0, l // 6 do p[#p + 1] = x + 2 + i * 6 p[#p + 1] = y + 3.4 + math.sin(i * 1.3 + t * 2) * 1.1 end p[#p + 1] = x + l p[#p + 1] = y + 3.4 p[#p + 1] = x + l p[#p + 1] = y + h - 2 poly(p, c) end F.frame(x, y + 0.6, w, h - 1.2, 4, 'A89C84', 0.9, 0.8) end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, 'E3C88E' }, { 1, 'F6E6BE' } }) dot(236, 36, 17, 'FFFBEA') glow(236, 36, 80, 'FFFBEA', 0.8) F.hills(1041, 88, 24, 204, 'C9A870', 1, 34) local t = second() for i = 0, 6 do dot(398 + math.sin(t / 6 + i) * 5, 96 - i * 15, 9 + i * 3, blk, 0.6) end F.flame(398, 112, 1.6)
        F.blob({ 430, 100, 366, 108, 344, 120, 336, 152, 350, 204, 430, 214 }, '7A5E3A') F.blob({ 336, 152, 350, 210, 366, 210, 350, 150 }, '5E4628') F.blob({ -20, 214, -20, 162, 90, 156, 190, 160, 214, 172, 206, 214 }, '7A5E3A') local r = random(1042) for i = 1, 12 do local x, y = r(356, 416), r(130, 200) line({ x, y, x + r(-5, 5), y + r(8, 20) }, '5E4628', 2) end
        for i = 0, 5 do line({ 344 - i * 23, 133, 352 - i * 14, 180 }, '4A3820', 3) end line({ 352, 156, 226, 146 }, '4A3820', 2) for i = 0, 10 do if i ~= 6 then at(216 + i * 13, 132, i == 9 and 0.2 or 0, 1, 1, function() rect(-6, -3, 11.4, 5, i % 2 == 0 and '8E6A42' or '7A5834') end) end end for i, x in ipairs({ 284, 304 }) do local y = 142 + (t * 13 + i * 24) % 60 line({ x, y, x + 5, y + 3 }, '4A3820', 2.4) end
        at(288 + math.sin(t * 3) * 0.5, 128, -0.05, 1.12, 1.12, function() rect(-52, -12, 100, 5, blk) rect(-54, -40, 58, 28, '6E6A52') for i = 0, 5 do rect(-52 + i * 10, -40, 1.6, 28, '4E4A38') end for i = 0, 4 do rrect(-50 + i * 11, -49, 9, 10, 2, 'E5482E') end F.blob({ 6, -12, 6, -42, 12, -47, 24, -46, 30, -28, 48, -25, 50, -12 }, '8E8A6E') poly({ 12, -41, 21, -41, 25, -28, 12, -28 }, bone) dot(17, -32, 4, blk) dot(47, -21, 3, 'FFF6C8') rect(-52, -20, 54, 6, bone) text('EXPLOSIVES', -25, -15, 6.4, 'E5482E', 'c', true) for _, x in ipairs({ -40, -24, 36 }) do dot(x, -4, 9, blk) dot(x, -4, 4, 'A89C84') end end)
        F.stamp(PAD - 2, 72, { size = 64, c = blk, c2 = 'B8321A', c3 = blk, upper = true, sub = 'Lato' }) at(56, 176, 0, 1, 1, function() rrect(-24, -24, 48, 48, 2, 'E8B23A') F.frame(-21, -21, 42, 42, 2, blk, 2) F.blob({ -10, -2, -9, -14, 0, -18, 9, -14, 10, -2, 5, 3, -5, 3 }, blk) dot(-4, -7, 2.6, 'E8B23A') dot(4, -7, 2.6, 'E8B23A') line({ -12, 6, 12, 15 }, blk, 3) line({ 12, 6, -12, 15 }, blk, 3) end)
    end, paper = F.fade('342F24', '15130E'),
}
