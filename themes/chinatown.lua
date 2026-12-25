-- Chinatown (1974): sigara dumanı, dedektif siluet, kırık gözlük, su kanalı, turuncu fenerler
local _ENV = F.env()
local amber, teal, blk, red = 'F0B050', '3E8A8A', '1A120E', 'D83E2A'
theme {
    font = 'League Spartan', data = 'P052', radius = 5,
    text = 'FBEBCB', dim = 'BFA07A', label = amber, accent = 'FFDA8E', warn = 'F6A23C', crit = 'FF6A4C',
    bars = { amber, '5EB0AC', red, 'A08C74', 'E8803A' }, net = { '5EB0AC', red },
    names = { system = 'J. J. Gittes, Investigations', net = 'Water and Power', io = 'Hall of Records', proc = 'Matrimonial Work', weather = 'Drought, 1937' }, title_h = 28,
    title = F.icon_title(function(x, y) line({ x, y - 9, x, y - 6 }, amber, 1.2) oval(x, y, 7.4, 6, red) for k = -1, 1 do F.flow({ x + k * 4, y - 5.4, x + k * 5.4, y, x + k * 4, y + 5.4 }, amber, 0.7) end rect(x - 3, y - 7, 6, 1.6, amber) rect(x - 3, y + 5.6, 6, 1.6, amber) line({ x, y + 7, x, y + 11 }, amber, 1.4) end, 'FBEBCB', { size = 16, dx = 23, rule = '7E5A34' }),
    -- kanalda akan su
    bar = function(x, y, w, h, pct, c, ghost) poly({ x, y + 1, x + w, y + 1, x + w - 3, y + h, x + 3, y + h }, '4A3626') if ghost > pct then rect(x + 2, y + 4, (w - 4) * ghost / 100, h - 5, c, 0.3) end local l, p = (w - 4) * pct / 100, {} if l > 4 then p = { x + 2, y + h - 1 } for i = 0, l // 5 do p[#p + 1] = x + 2 + i * 5 p[#p + 1] = y + 3.4 + math.sin(i * 1.1 + second()) * 1.2 end p[#p + 1] = x + 2 + l p[#p + 1] = y + 3.6 p[#p + 1] = x + 2 + l p[#p + 1] = y + h - 1 poly(p, c) end end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, 'C8702E' }, { 1, 'F8D48A' } }) for i = 0, 3 do local x = 212 + i * 62 rect(x - 2, 0, 1, 18 + i % 2 * 16, blk) oval(x, 36 + i % 2 * 16, 19, 15, red) for k = -1, 1 do F.flow({ x + k * 10, 23 + i % 2 * 16, x + k * 14, 36 + i % 2 * 16, x + k * 10, 49 + i % 2 * 16 }, amber, 1) end rect(x - 7, 19 + i % 2 * 16, 14, 4, amber) rect(x - 7, 49 + i % 2 * 16, 14, 4, amber) for k = -1, 1 do line({ x + k * 3, 53 + i % 2 * 16, x + k * 3, 62 + i % 2 * 16 }, amber, 1) end glow(x, 36 + i % 2 * 16, 34, amber, 0.4) end
        rect(0, 172, W, 32, teal) for i = 0, 3 do F.flow({ -10, 178 + i * 7, 70, 175 + i * 7, 160, 180 + i * 7, 250, 175 + i * 7, 340, 180 + i * 7, 430, 176 + i * 7 }, 'BFE4DC', 1.2, 0.6) end
        at(310, 206, 0, 2.2, 2.2, function() F.blob({ -23, 5, -21, -20, -8, -28, 8, -28, 21, -20, 23, 5 }, blk) poly({ -5, -28, 6, -28, 0.6, -12 }, 'F6E6C6') poly({ -1, -26, 2.6, -26, 3, -13, 0.8, -9, -1.4, -13 }, red) oval(0, -36, 7, 8.6, 'D8A070') rect(-3, -35, 7, 2.4, 'FFFFFF') line({ -4, -36, 5, -33 }, 'FFFFFF', 1.4) oval(0, -41, 15, 2.8, blk, 1, -0.08) F.blob({ -8, -42, -7, -51, 0, -49, 7, -52, 9, -42 }, blk) rect(-7.6, -44.4, 16, 2.4, teal) line({ 5, -31, 13, -30 }, 'FFFFFF', 1.4) dot(13.6, -30, 1, 'FF6A2A') end) local t = second() for i = 0, 7 do F.flow({ 340 + i * 3, 140 - i * 16, 352 + i % 2 * 14 - 7 + i * 3, 132 - i * 16, 343 + i * 4, 124 - i * 16 }, 'FFF6E0', 2 + i * 0.9, 0.65 - i * 0.07) end
        F.stamp(PAD - 2, 72, { size = 58, c = blk, c2 = 'A82A16', c3 = '2E1E14', sub = 'P052' }) at(62, 162, -0.12, 1, 1, function() rrect(-32, -10, 27, 21, 8, 'FFFFFF', 0.4) rrect(5, -10, 27, 21, 8, 'FFFFFF', 0.4) F.frame(-32, -10, 27, 21, 8, blk, 2.4) F.frame(5, -10, 27, 21, 8, blk, 2.4) F.flow({ -5, -2, 0, -5, 5, -2 }, blk, 2.4) line({ 8, -8, 17, 0, 14, 9 }, blk, 1) line({ 17, 0, 30, -4 }, blk, 1) line({ 32, -3, 48, -10 }, blk, 2.4) end)
    end, paper = F.fade('422A1C', '1E130D'),
}
