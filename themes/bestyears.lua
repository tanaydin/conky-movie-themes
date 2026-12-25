-- The Best Years of Our Lives (1946): bombardıman uçağı mezarlığı, piyano barı, madalya, küçük kasaba, evin kapısı
local _ENV = F.env()
local olive, sky, gold, red, cream = '7A8452', '8EB4C4', 'D8A84A', 'B8402E', 'F8F0DC'
theme {
    font = 'P052', data = 'Lato', radius = 5,
    text = '34382A', dim = '85866E', label = '5E6A34', accent = 'A8381F', warn = '946008', crit = 'B82C1C',
    bars = { olive, '5E94A8', gold, 'A3A28E', red }, net = { '5E94A8', olive },
    names = { system = 'Boone City', net = 'Butch’s Piano', io = 'The Drugstore', proc = 'Three Men Home', weather = 'From the Nose of a B-17' }, title_h = 28,
    title = F.icon_title(function(x, y) dot(x, y, 4, gold) for s = -1, 1, 2 do for k = 0, 2 do F.blob({ x + s * 4, y - 2 + k * 2, x + s * 13, y - 6 + k * 3, x + s * (12 - k * 2), y - 3 + k * 3 }, gold) end end F.star(x, y, 3, cream, 1) end, '34382A', { size = 17, dx = 32, italic = true, bold = false, rule = 'C2BE98' }),
    -- hizmet şeritleri (rozet)
    bar = F.cells(14, function(x, y, h, c, a) rect(x, y + 1, 12.6, h - 2, c, a) if a == 1 then rect(x + 2, y + 1, 1.6, h - 2, cream) rect(x + 5, y + 1, 2.6, h - 2, red) rect(x + 9, y + 1, 1.6, h - 2, cream) end end, 'DAD3B8', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '9EC4D2' }, { 1, 'FAEBCB' } }) F.cloud(220, 30, 0.9, 'FFFFFF', 0.85) F.cloud(388, 34, 0.8, 'FFFFFF', 0.85) F.hills(1181, 110, 6, 204, 'C2C08E', 1, 50, true) rect(0, 122, W, 82, 'B0AC74') for i = 0, 5 do at(190 + i * 44, 126 + i % 2 * 3, 0, 0.42, 0.42, function() F.blob({ -40, 0, -34, -13, 26, -15, 44, -6, 40, 3, -30, 5 }, '8E9678') poly({ -36, -8, -46, -34, -30, -32, -20, -12 }, '8E9678') rect(-8, -8, 54, 5, '7A8268') end) end
        at(306, 172, 0, 1.06, 1.06, function() poly({ -84, -18, -110, -72, -84, -70, -56, -30 }, 'A3AAA0') F.blob({ -92, -14, -70, -32, -10, -46, 44, -50, 78, -36, 88, -18, 76, 0, 30, 9, -50, 4 }, 'C2C8BE') F.blob({ 58, -44, 80, -34, 88, -18, 78, -2, 60, 4 }, 'DCEEF2') for i = 0, 3 do line({ 60 + i * 7, -43 + i * 3, 60 + i * 7, 2 - i * 1.6 }, '7E867C', 1.4) end line({ 58, -20, 88, -18 }, '7E867C', 1.4) F.blob({ 14, -48, 22, -60, 42, -60, 50, -49 }, 'DCEEF2') line({ 32, -60, 32, -49 }, '7E867C', 1.2) dot(-30, -22, 11, '3E5E8A') F.star(-30, -22, 10, 'FFFFFF', 1) poly({ -8, -10, 40, -10, 22, 18, -40, 18 }, 'A3AAA0') for _, x in ipairs({ -8, 24 }) do rrect(x - 8, -9, 24, 15, 6, '8E968A') local a = second() * 0.0 line({ x + 17, -17, x + 17, 14 }, '3A3E34', 2.4) dot(x + 16, -1.6, 3, '3A3E34') end rect(20, 16, 4, 16, '3A3E34') dot(22, 30, 9, '2A2A26') end) at(383, 164, 0, 1, 1, function() end)
        for i, q in ipairs({ { 212, '5E6A44' }, { 236, '34486A' }, { 260, '8E7A4E' } }) do at(q[1], 200, 0, 1.25, 1.25, function() F.man(0, 0, 1.02 - i * 0.02, q[2]) if i == 2 then rrect(-6, -45, 12, 4, 2, 'FFFFFF') else oval(0, -42, 7.4, 1.8, q[2]) F.wedge(0, -42, 5.4, math.pi, 2 * math.pi, q[2]) end rect(8, -13, 8, 10, '5E4A30') end) end
        F.veil('C5D8D2', 186, 122, 0.8) F.stamp(PAD - 2, 72, { size = 60, c = '34382A', c2 = 'A8381F', c3 = '34382A' }) at(66, 184, 0, 1, 1, function() rect(-46, -16, 92, 26, '4A2E1E') for i = 0, 12 do rect(-43 + i * 6.7, -11, 6, 18, 'FFFDF4') end for i = 0, 11 do if i % 7 ~= 2 and i % 7 ~= 6 then rect(-39 + i * 6.7, -11, 3.6, 11, '1E1A16') end end local k = second() % 13 rect(-43 + k * 6.7, 3, 6, 4, gold) end)
    end, paper = F.fade('FCF7E8', 'EFE8CF'),
}
