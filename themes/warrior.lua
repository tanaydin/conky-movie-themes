-- Warrior (2011): kafes telleri, iki kardeş yüz yüze, bantlı eller, çelik şehir Pittsburgh, tahta denklem
local _ENV = F.env()
local red, steel, blk = 'D8402E', '7EA2B8', '12161A'
theme {
    font = 'Liberation Sans Narrow', data = 'Lato', upper = true, radius = 2,
    text = 'F0EEE8', dim = '98A2AA', label = 'B4CEDC', accent = 'FFB08A', warn = 'EDA444', crit = 'FF5E4A',
    bars = { red, steel, 'D9CDB0', '868E94', 'E88A44' }, net = { steel, red },
    names = { system = 'Sparta, Round 1', net = 'Corner Advice', io = 'The Heavy Bag', proc = 'Fight Card', weather = 'Pittsburgh Steel' },
    core = function(i) return ({ 'Tommy', 'Bren', 'Frank', 'Paddy' })[i] or 'Core ' .. i end, title_h = 26,
    title = function(y, name, note) poly({ PAD, y + 1, PAD + 186, y + 1, PAD + 178, y + 21, PAD, y + 21 }, red) poly({ PAD + 188, y + 1, W - PAD, y + 1, W - PAD, y + 21, PAD + 180, y + 21 }, '2E4A5C') text(name, PAD + 7, y + 16.5, 15.5, 'FFFFFF', 'l', true) if note then text(note, W - PAD - 6, y + 15.5, 10, 'D5E3EA', 'r', false, 'Lato') end end,
    -- el bandajı sarımları
    bar = function(x, y, w, h, pct, c, ghost) rrect(x, y + 1, w, h - 2, 3, '30383F') if ghost > pct then rrect(x, y + 1, w * ghost / 100, h - 2, 3, c, 0.3) end local l = w * pct / 100 if l > 4 then rrect(x, y + 1, l, h - 2, 3, c) for i = 0, l // 7 - 1 do line({ x + 2 + i * 7, y + h - 1.4, x + 7 + i * 7, y + 1.4 }, blk, 1.1, 0.55) end rect(x + l - 4, y, 4, h, 'F0EEE8') end end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, blk }, { 1, '35424C' } }) for i = 0, 4 do local x = 200 + i * 50 rect(x - 12, 4, 24, 6, 'E3EEF4') poly({ x - 12, 10, x + 12, 10, x + 44, 180, x - 44, 180 }, 'E3EEF4', 0.08) glow(x, 8, 34, 'E3EEF4', 0.6) end local r = random(821) for i = 1, 110 do dot(r(170, 420), r(96, 136), r(3, 5), i % 9 == second() % 9 and 'E3EEF4' or '1E262C') end rect(150, 136, 280, 68, '4E5A62') oval(306, 172, 122, 24, 'B9C0C0') oval(306, 172, 118, 21, 'D5D9D4') at(306, 172, 0, 1, 0.18, function() ring(0, 0, 52, red, 7) end)
        for i, q in ipairs({ { 262, 1, 'C98E68', '2A2E34' }, { 350, -1, 'D8A47E', red } }) do local s = math.sin(second() * 1.3 + i) * 2 at(q[1] + s, 184, 0, 1.75 * q[2], 1.75, function() line({ -4, -20, -12, -9, -11, 0 }, q[3], 5.4) line({ 4, -20, 11, -10, 8, 0 }, q[3], 5.4) F.blob({ -9, -12, -8, -22, 7, -22, 10, -11, 1, -14 }, q[4]) F.blob({ -8, -21, -11, -36, -4, -41, 6, -40, 10, -34, 7, -21 }, q[3]) line({ 8, -36, 17, -30, 19, -40 }, q[3], 5) line({ -7, -37, 3, -28, 13, -34 }, q[3], 5) rrect(15.6, -45, 7, 8, 2.4, blk) rrect(10, -39, 7, 7.4, 2.4, blk) dot(3, -46, 5.2, q[3]) F.blob({ -3, -46, -2, -52, 5, -53, 8.4, -48, 3, -49 }, '2A1E18') end) end
        for i = 0, 17 do line({ 170 + i * 16, 20, 170 + i * 16 - 62, 200 }, 'A9B8C2', 0.8, 0.28) line({ 108 + i * 18, 20, 108 + i * 18 + 62, 200 }, 'A9B8C2', 0.8, 0.28) end rect(150, 192, 280, 12, blk) rect(150, 190, 280, 3, red) for _, x in ipairs({ 190, 412 }) do rect(x, 10, 8, 190, blk) rect(x + 1, 40, 6, 126, red) end
        F.veil(blk, 200, 204, 0.95) F.stamp(PAD - 2, 72, { size = 64, c = 'FFFFFF', c2 = 'FF7A5E', c3 = 'D5E0E6', upper = true, sub = 'Lato' }) at(62, 172, 0, 1, 1, function() F.blob({ -28, 14, -30, -8, -22, -18, 12, -20, 24, -12, 24, 6, 14, 16 }, 'E9E2D0') for i = 0, 3 do rrect(-20 + i * 10.4, -21, 9.4, 14, 4, 'D8A47E') end for i = 0, 3 do line({ -28, -2 + i * 5, 23, -6 + i * 5 }, 'B9B09A', 1.2) end rrect(16, -6, 13, 9, 4, 'D8A47E') end)
    end, paper = F.fade('232B32', '0E1216'),
}
