-- Rocky (1976): 72 basamak, kollar havada siluet, Philadelphia sabahı, et kancası, gri eşofman, eldivenler
local _ENV = F.env()
local red, blue, gold, blk, bone = 'D8342C', '3E6EA8', 'F2BE4A', '14161C', 'F2ECE0'
theme {
    font = 'League Spartan', data = 'Lato', upper = true, radius = 3,
    text = bone, dim = '9CA0AC', label = 'F6CE74', accent = 'FFE09A', warn = 'F2A43E', crit = 'F55C4A',
    bars = { red, '6E9AD8', gold, '8A8E9A', 'EE8646' }, net = { '6E9AD8', red },
    names = { system = 'Mighty Mick’s Gym', net = 'Yo, Adrian!', io = 'Five Raw Eggs', proc = 'Going the Distance', weather = 'Philadelphia, 4 A.M.' },
    core = function(i) return 'Round ' .. i end, title_h = 27,
    title = F.icon_title(function(x, y) F.blob({ x - 7, y + 3, x - 8, y - 5, x - 2, y - 9, x + 6, y - 7, x + 8, y, x + 4, y + 4 }, red) F.blob({ x - 8, y - 3, x - 10, y + 2, x - 6, y + 4, x - 4, y - 1 }, 'F0665A') rect(x - 5, y + 4, 9, 4, bone) end, bone, { size = 15.5, dx = 27, rule = '4E566A' }),
    -- merdiven: her basamak yükselir
    bar = function(x, y, w, h, pct, c, ghost) local n = w // 6 for i = 0, n - 1 do local p, s = (i + 0.5) / n * 100, 3 + (h - 3) * i / n local on = p <= pct rect(x + i * 6, y + h - s, 5.4, s, on and c or p <= ghost and c or '353B4A', on and 1 or p <= ghost and 0.4 or 1) end end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '3E5A8E' }, { 0.6, 'F09A6A' }, { 1, 'FFDDA0' } }) dot(304, 108, 34, 'FFF4D0') glow(304, 108, 130, 'FFE9B0', 0.85) F.city(1081, 146, 20, 64, '7A5E7E', 'FFE0A0', 16, 28) poly({ 246, 146, 252, 74, 256, 60, 260, 74, 266, 146 }, '7A5E7E') rect(255, 44, 2, 20, '7A5E7E') for i = 0, 7 do local y = 146 + i * 7.4 local e = i * 11 rect(202 - e, y, 204 + e * 2, 8, i % 2 == 0 and 'B9A898' or '9A8A80') rect(202 - e, y, 204 + e * 2, 1.4, 'E3D5C2') end
        at(304, 146, 0, 1.62, 1.62, function() local s = second() % 4 == 0 and -2 or 0 at(0, s, 0, 1, 1, function() line({ -4, -20, -9, -9, -9, 0 }, '5E6470', 6) line({ 4, -20, 9, -9, 10, 0 }, '5E6470', 6) rect(-13, -3, 7, 4, blk) rect(7, -3, 7, 4, blk) F.blob({ -9, -18, -11, -36, -4, -41, 4, -41, 11, -36, 9, -18 }, '7E8490') line({ -9, -37, -17, -46, -14, -59 }, '7E8490', 5) line({ 9, -37, 17, -46, 14, -59 }, '7E8490', 5) dot(-14, -61, 3.4, 'C8946E') dot(14, -61, 3.4, 'C8946E') dot(0, -46, 5.4, 'C8946E') F.blob({ -6, -45, -6, -51, 0, -54, 6, -51, 6, -45, 0, -48 }, blk) line({ -4, -40, 0, -34, 4, -40 }, red, 1.6) end) end)
        F.bird(220, 54, 0.8, blk) F.bird(382, 40, 0.7, blk) F.bird(396, 52, 0.6, blk) F.veil('6E5E7E', 184, 146, 0.55) F.stamp(PAD - 2, 72, { size = 62, c = 'FFFFFF', c2 = 'FFD87A', c3 = 'FFF2E4', upper = true }) at(52, 178, 0, 1, 1, function() F.flow({ -14, -14, 0, -32, 16, -14 }, bone, 2) for i, q in ipairs({ { -14, -0.2 }, { 17, 0.2 } }) do at(q[1], 4, q[2], i == 1 and 1 or -1, 1, function() rect(-7, -17, 14, 8, bone) F.blob({ -10, -9, -13, 6, -7, 18, 7, 18, 12, 6, 9, -9 }, red) F.blob({ 8, -7, 15, -1, 13, 9, 7, 6 }, 'A82018') F.flow({ -8, 0, -7, 8, -3, 13 }, 'F0665A', 2) end) end end)
    end, paper = F.fade('262A36', '0E1015'),
}
