-- Gone with the Wind (1939): kızıl gökyüzü, konak ve meşe, geniş etekli siluet, alev alev Atlanta
local _ENV = F.env()
local blk, gold = '1E0C0A', 'FFC45A'
theme {
    font = 'P052', data = 'Lato', radius = 4,
    text = 'FFEAD0', dim = 'CB9C80', label = gold, accent = 'FFDC92', warn = 'FFA640', crit = 'FF7058',
    bars = { 'F0683A', '7EA88A', gold, 'A88878', 'D83A34' }, net = { '7EA88A', 'F0683A' },
    names = { system = 'Tara', net = 'Twelve Oaks Gossip', io = 'The Green Curtains', proc = 'I’ll Think About It Tomorrow', weather = 'Another Day' }, title_h = 28,
    title = function(y, name, note) text(name, PAD, y + 17, 18.5, gold, 'l', true, nil, true) if note then text(note, W - PAD, y + 16, 10.5, 'CB9C80', 'r', false, 'Lato') end F.flow({ PAD, y + 24, PAD + 40, y + 21, PAD + 70, y + 24.4, PAD + 160, y + 22, PAD + 260, y + 23.6, W - PAD, y + 22 }, 'F0683A', 1.4) end,
    -- rüzgârda dalgalanan kurdele
    bar = function(x, y, w, h, pct, c, ghost) local function rib(q, col, a) local L, t = w * q / 100, {} if L < 4 then return end local n = math.max(3, L // 7) for i = 0, n do t[#t + 1] = x + L * i / n t[#t + 1] = y + 3 + math.sin(i * 0.8) * 1.6 end for i = n, 0, -1 do t[#t + 1] = x + L * i / n t[#t + 1] = y + 8 + math.sin(i * 0.8 + 0.5) * 1.6 end poly(t, col, a) end rib(100, '5E2C22', 1) if ghost > pct then rib(ghost, c, 0.4) end rib(pct, c, 1) end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '8E1E1A' }, { 0.5, 'F0662A' }, { 1, 'FFD070' } }) glow(290, 140, 150, 'FFE69A', 0.8) for i = 0, 10 do oval(170 + i * 27, 22 + i * 31 % 80, 60, 5 + i % 3 * 2, i % 2 == 0 and 'B8301E' or 'FFA04A', 0.45) end F.city(711, 160, 6, 22, '5E1A12', nil, 14, 24) local t = second() for i = 0, 9 do F.flame(176 + i * 13, 160, 0.7 + (i + t) % 3 * 0.18, 'F0662A') end F.blob({ -20, 224, -20, 172, 90, 176, 210, 164, 320, 156, 440, 164, 440, 224 }, blk)
        at(222, 170, 0, 1, 1, function() rect(-24, -30, 52, 30, blk) poly({ -29, -30, 2, -45, 33, -30 }, blk) for i = 0, 4 do rect(-27 + i * 13, -30, 3, 30, 'E9A070', 0.7) end for i = 0, 2 do rect(-17 + i * 14, -22, 6, 10, 'FFD88A') end end)
        F.blob({ 376, 170, 380, 120, 372, 84, 384, 84, 392, 122, 400, 170 }, blk) for _, q in ipairs({ { 372, 60, 34 }, { 408, 52, 36 }, { 340, 74, 25 }, { 392, 30, 34 }, { 352, 48, 25 }, { 424, 80, 26 } }) do oval(q[1], q[2], q[3], q[3] * 0.72, blk) end F.flow({ 382, 96, 350, 84, 330, 92 }, blk, 5) for i = 0, 4 do F.flow({ 322 + i * 9, 86, 320 + i * 9, 98, 323 + i * 9, 108 }, blk, 2) end
        at(302, 162, 0, 1.25, 1.25, function() local w_ = math.sin(t / 2) * 2 F.blob({ -27 + w_, 4, -17, -14, -5, -28, 5, -28, 17, -14, 27 + w_, 4, 0, 7 }, blk) F.blob({ -5.6, -27, -6.4, -40, 0, -43, 6.4, -40, 5.6, -27 }, blk) dot(0, -49, 5, blk) F.blob({ -5, -50, -9, -42, -4, -44 }, blk) oval(0, -52, 12, 2.6, blk, 1, -0.1) F.blob({ -6, -52, -5, -58, 5, -59, 6, -53 }, blk) line({ 5, -38, 13, -28, 7, -25 }, blk, 3) F.flow({ -4, -53, -15, -46 + w_, -24, -48 - w_ }, blk, 1.8) end)
        F.stamp(PAD - 2, 72, { size = 60, c = 'FFF2DC', c2 = 'FFDC92', c3 = 'FFEAD0' })
    end, paper = F.fade('4E1E18', '230C0A'),
}
