-- Pirates of the Caribbean: Curse of the Black Pearl (2003): siyah yelkenli, ay ışığı, dönen pusula, Aztek altını, hazine haritası
local _ENV = F.env()
local gold, sea, blk, bone, red = 'F0BE4A', '2E8A94', '0C1418', 'F0E6CE', 'C8342A'
theme {
    font = 'URW Bookman', data = 'Lato', radius = 5,
    text = 'F2EAD6', dim = '94AAA6', label = gold, accent = 'FFE59A', warn = 'F0A444', crit = 'F0664E',
    bars = { gold, '4EB8C0', red, '8A9C9A', 'E08A4A' }, net = { '4EB8C0', gold },
    names = { system = 'The Black Pearl', net = 'Tortuga Rumours', io = 'Isla de Muerta', proc = 'The Crew', weather = 'Port Royal, Moonlit' }, title_h = 28,
    title = F.icon_title(function(x, y) F.blob({ x - 6, y, x - 5, y - 7, x, y - 9, x + 5, y - 7, x + 6, y, x + 3, y + 3, x - 3, y + 3 }, bone) dot(x - 2.4, y - 3, 1.8, blk) dot(x + 2.4, y - 3, 1.8, blk) line({ x - 8, y + 4, x + 8, y + 9 }, bone, 2) line({ x + 8, y + 4, x - 8, y + 9 }, bone, 2) end, gold, { size = 15.5, dx = 26, italic = true, rule = '2E6A70' }),
    -- lanetli altınlar
    bar = F.cells(9, function(x, y, h, c, a) dot(x + 4, y + 5.6, 4.2, c, a) if a == 1 then ring(x + 4, y + 5.6, 2.8, '3A2A10', 0.7) dot(x + 3, y + 5, 0.7, '3A2A10') dot(x + 5, y + 5, 0.7, '3A2A10') rect(x + 2.8, y + 7, 2.4, 0.7, '3A2A10') end end, '21424A', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '0E2A3A' }, { 0.7, '2E7A84' }, { 1, '7EB8A8' } }) F.stars(1071, 45, 160, 0, 260, 90, 'FFFFFF') dot(362, 46, 27, 'F6F2D8') glow(362, 46, 90, 'E3F2D8', 0.7) dot(354, 40, 4, 'D5D0B0') dot(370, 54, 5.4, 'D5D0B0') for i = 0, 4 do oval(190 + i * 60 + math.sin(second() / 8 + i) * 12, 62 + i % 2 * 13, 42, 5, '0E2A3A', 0.5) end rect(0, 166, W, 38, '14505A') for i = 0, 10 do rect(334 + math.sin(i * 2 + second() / 2) * 11, 168 + i * 3.4, 48 - i * 2, 1.6, 'F6F2D8', 0.55) end
        at(284, 172 + math.sin(second() / 2), math.sin(second() / 3) * 0.03, 1.08, 1.08, function() F.blob({ -72, -28, -66, -4, -52, 4, 48, 4, 64, -14, 74, -26, 40, -18, -40, -18, -52, -30 }, blk) line({ 66, -22, 96, -44 }, blk, 2.4) for i = 0, 5 do rect(-44 + i * 16, -10, 6, 5, gold, 0.9) end rect(-68, -24, 12, 7, 'FFD88A') for i, q in ipairs({ { -36, 100, 26 }, { 4, 118, 32 }, { 42, 94, 24 } }) do line({ q[1], -16, q[1], -q[2] - 6 }, blk, 2.6) for k = 0, 2 do local w_, y = q[3] - k * 7, -24 - k * (q[2] - 14) / 3 local hh = (q[2] - 20) / 3 F.blob({ q[1] - w_, y, q[1] - w_ + 3, y - hh, q[1] + w_ - 3, y - hh, q[1] + w_ + 4, y, q[1] + w_ * 0.5, y - 4, q[1] - w_ * 0.4, y - 3 }, k == 1 and '1A262C' or '121C22') end end F.blob({ 44, -76, 90, -40, 58, -30 }, '121C22') at(4, -124, 0, 1, 1, function() F.blob({ 0, 0, 16, -4, 27, 1, 16, 7, 0, 12 }, blk) dot(12, 3, 2.4, bone) end) for _, x in ipairs({ -36, 42 }) do line({ x, -90, x > 0 and 70 or -66, -22 }, blk, 0.7) end end)
        F.blob({ 0, 214, 0, 190, 80, 186, 200, 194, 420, 190, 420, 214 }, '0E3A44') F.stamp(PAD - 2, 72, { size = 54, c = 'FFF8E4', c2 = gold, c3 = 'E3EADB' }) at(58, 172, 0, 1, 1, function() rrect(-24, -24, 48, 48, 5, '3A2418') dot(0, 0, 20, 'E9DDBA') ring(0, 0, 20, gold, 2) for i = 0, 7 do local a = i * 0.785 line({ math.cos(a) * 14, math.sin(a) * 14, math.cos(a) * 18, math.sin(a) * 18 }, blk, 1.3) end at(0, 0, math.sin(second() * 0.7) * 2.4, 1, 1, function() poly({ -3, 0, 0, -14, 3, 0 }, red) poly({ -3, 0, 0, 14, 3, 0 }, blk) end) dot(0, 0, 2.4, gold) end)
    end, paper = F.fade('163640', '08161B'),
}
