-- The Sting (1973): Saturday Evening Post çerçevesi, at yarışı tahtası, iskambil, iki fötr
local _ENV = F.env()
local red, navy, gold, cream = 'B8302A', '24405E', 'D89A32', 'F8ECCF'
theme {
    font = 'URW Bookman', data = 'Lato', radius = 3,
    text = '3A2A1E', dim = '8A7258', label = 'A8321E', accent = 'B8301C', warn = 'A25E00', crit = 'C02414',
    bars = { red, '3E7A9A', gold, '8A7A6A', 'D8662A' }, net = { '3E7A9A', red },
    names = { system = 'The Set-Up', net = 'The Wire', io = 'The Hook', proc = 'The Players', weather = 'Chicago, 1936' }, title_h = 28,
    title = function(y, name, note, i) at(PAD + 8, y + 11, -0.12, 1, 1, function() rrect(-7, -10, 14, 20, 2, 'FFFFFF') F.frame(-7, -10, 14, 20, 2, 'B9A27E', 0.8) text(({ '♠', '♥', '♣', '♦', '♠' })[i] or '♥', 0, 4.4, 12, i % 2 == 0 and red or '2A2420', 'c', false, 'DejaVu Sans') end) text(name, PAD + 24, y + 17, 17, 'A8321E', 'l', true) if note then text(note, W - PAD, y + 16, 10.5, '8A7258', 'r', false, 'Lato') end rect(PAD + 24, y + 22, F.INNER - 24, 0.8, 'A8321E') rect(PAD + 24, y + 24, F.INNER - 24, 0.8, 'A8321E') end,
    -- at yarışı
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + h - 2, w, 1.4, 'C9B48C') for i = 0, w // 20 do rect(x + i * 20, y + h - 5, 1.2, 4, 'C9B48C') end if ghost > pct then rect(x, y + h - 2, w * ghost / 100, 1.4, c, 0.5) end local X = x + math.max(9, w * pct / 100 - 4) rect(x, y + h - 2.4, X - x, 2.2, c) at(X - 3, y + h - 2, 0, 0.17, 0.17, function() F.horse(0, 0, 1, c, '3A2A1E', { run = true }) end) end,
    clip = true, header_h = 202,
    header = function()
        rect(0, 0, W, 202, cream) F.frame(8, 8, W - 16, 188, 3, red, 3) F.frame(13, 13, W - 26, 178, 2, navy, 1) rect(202, 24, 198, 98, '2E4A3E') F.frame(202, 24, 198, 98, 0, '8E5E34', 4) for i = 0, 4 do rect(212, 44 + i * 15, 178, 0.7, 'E9E4D0', 0.5) text(({ 'LUCKY DAN', 'BLUE NOTE', 'SYPHON', 'WRECKING CREW', 'MADE TO ORDER' })[i + 1], 214, 41 + i * 15, 9.5, 'F2EEDC', 'l', false, 'Liberation Mono') text(({ '4-1', '8-1', '5-2', '3-1', '12-1' })[i + 1], 388, 41 + i * 15, 9.5, i == second() // 2 % 5 and 'FFD86A' or 'F2EEDC', 'r', true, 'Liberation Mono') end
        for i, q in ipairs({ { 252, navy, 'D89A32', -1 }, { 340, '7A4A2E', '3E7A9A', 1 } }) do at(q[1], 194, 0, 2.1 * q[4], 2.1, function() F.blob({ -21, 3, -19, -19, -8, -27, 8, -27, 19, -19, 21, 3 }, q[2]) poly({ -5, -27, 6, -27, 0.5, -8 }, 'FFFFFF') poly({ -1, -24, 2.4, -24, 3, -12, 0.6, -8, -1.8, -12 }, q[3]) dot(0.6, -34, 7.6, 'E8B48A') if i == 2 then F.flow({ -2, -31, 2, -32, 6, -31 }, 'A87838', 2) end oval(1, -39, 14, 2.8, q[2], 1, -0.12) F.blob({ -7.4, -40, -6, -49, 1, -47, 8, -50, 9, -41 }, q[2]) rect(-7, -42.6, 16, 2.6, q[3]) end) end
        F.stamp(PAD + 2, 74, { size = 54, c = navy, c2 = red, c3 = '3A2A1E' }) for i = 0, 4 do at(40 + i * 20, 170, -0.3 + i * 0.15, 1, 1, function() rrect(-9, -15, 18, 27, 2, 'FFFFFF') F.frame(-9, -15, 18, 27, 2, 'B9A27E', 0.8) text(({ '10', 'J', 'Q', 'K', 'A' })[i + 1], 0, 2, 11, i % 2 == 0 and '2A2420' or red, 'c', true) end) end
    end, paper = F.fade('F8EED6', 'EFDDB8'),
}
