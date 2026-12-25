-- Hamilton (2020): döner sahne, tuğla duvar ve halatlar, siyah yıldız, tüy kalem, sahne ışığı
local _ENV = F.env()
local gold, wood = 'E3AE4A', '7A4A2A'
theme {
    font = 'League Spartan', data = 'P052', upper = true, radius = 2,
    text = 'F8ECD2', dim = 'BFA27E', label = gold, accent = 'FFD98A', warn = 'F0A040', crit = 'F06A4E',
    bars = { gold, 'C86A3A', '9AA8B8', 'A08C74', 'E8502E' }, net = { '9AA8B8', gold },
    names = { system = 'The Room Where It Happens', net = 'Non-Stop', io = 'Federalist Papers', proc = 'Ensemble', weather = 'Hurricane' }, title_h = 27,
    title = F.icon_title(function(x, y) F.star(x, y, 8.6, gold) end, 'F8ECD2', { size = 14, rule = '7E5A34' }),
    -- mürekkep çizgisi ve tüy kalem
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + 8.4, w, 0.9, '6A4E34') if ghost > pct then rect(x, y + 8, w * ghost / 100, 1.6, c, 0.45) end local l, p = w * pct / 100, {} for i = 0, l // 3 do p[#p + 1] = x + i * 3 p[#p + 1] = y + 7.4 + math.sin(i * 1.2) * 1.6 end if #p > 4 then F.flow(p, c, 2) end local X = x + l F.blob({ X, y + 8.6, X + 3, y + 2, X + 9, y - 3, X + 8, y + 2, X + 3, y + 6.4 }, 'F8ECD2') end,
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, '4A2A1C') for j = 0, 12 do for i = 0, 12 do rect(i * 36 - j % 2 * 18, j * 11, 34.6, 9.6, (i * 5 + j * 3) % 7 < 3 and '6E3E2A' or '623624') end end for i = 0, 3 do rect(176 + i * 74, 0, 6, 142, '3A2014') line({ 196 + i * 74, 0, 200 + i * 74, 142 }, 'B8946A', 1.4) line({ 204 + i * 74, 0, 206 + i * 74, 142 }, 'B8946A', 1.4) end rect(170, 62, 260, 7, wood) for i = 0, 25 do rect(172 + i * 10, 44, 1.6, 18, wood) end rect(170, 42, 260, 3, wood)
        rect(0, 142, W, 62, '9A6238') local a = second() * 0.05 at(302, 174, 0, 1, 0.24, function() dot(0, 0, 112, 'B87A48') ring(0, 0, 112, '6A3E20', 3) ring(0, 0, 76, '6A3E20', 2.4) for i = 0, 11 do local q = a + i * math.pi / 6 line({ math.cos(q) * 78, math.sin(q) * 78, math.cos(q) * 111, math.sin(q) * 111 }, '8E562E', 2) end end)
        poly({ 292, 0, 312, 0, 366, 182, 238, 182 }, 'FFF0C0', 0.26) for i, x in ipairs({ 226, 254, 350, 380 }) do F.man(x, 170 + i % 2 * 6, 1.05, 'E3D2B0', { coat = true, arm = i > 2 and { -18, -30 } or { 18, -30 } }) end
        at(302, 182, 0, 1.75, 1.75, function() local c = '1A1210' line({ -2, -20, -8, -8, -7, 1 }, 'F4EAD6', 5) line({ 3, -20, 9, -10, 9, 1 }, 'F4EAD6', 5) for _, x in ipairs({ -7, 9 }) do line({ x, -6, x, 1 }, c, 5) end F.blob({ -8, -16, -9, -38, 0, -42, 9, -38, 8, -16, 14, -7, 5, -14, -5, -14, -14, -7 }, '2E4A7A') poly({ -3, -41, 4, -41, 0.5, -24 }, 'FFFFFF') line({ 7, -37, 15, -50, 14, -62 }, '2E4A7A', 4.4) line({ -7, -37, -15, -27 }, '2E4A7A', 4.4) dot(0, -47, 5.2, 'C89468') F.blob({ -5, -47, -5, -53, 4, -53, 6, -48, 0, -50 }, c) line({ -5, -46, -9, -41 }, c, 2.4) end)
        F.veil('4A2A1C', 196, 142, 0.7) F.stamp(PAD - 2, 72, { size = 60, c = gold, c2 = 'FFF0CC', c3 = 'F8ECD2', upper = true, sub = 'P052' }) F.star(50, 172, 22, '1A1210') poly({ 46, 158, 54, 158, 50, 136 }, '1A1210')
    end, paper = F.fade('3E2416', '1E110A'),
}
