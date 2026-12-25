-- Yojimbo (1961): rüzgârlı kasaba sokağı, iki çete arasında ronin, sake fıçıları, tahta takırtısı
local _ENV = F.env()
local ink, paper_ = '191714', 'DDD3BC'
theme {
    font = 'Noto Serif CJK JP', data = 'Liberation Sans', radius = 1,
    text = 'EDE6D4', dim = 'A29A88', label = 'DACBA4', accent = 'FFEABA', warn = 'DCA254', crit = 'E46A52',
    bars = { 'DACBA4', 'A8AEAA', 'C89E68', '86806F', 'CE6A44' }, net = { 'A8AEAA', 'C89E68' },
    names = { system = '用心棒  The Bodyguard', net = '風  Dust and Wind', io = '酒蔵  Sake Brewery', proc = '二つの組  Two Gangs', weather = '桑畑  Mulberry Fields' }, title_h = 27, graph = area_graph,
    title = function(y, name, note) rect(PAD - 4, y + 2, 5, 18, 'C8402E') text(name, PAD + 9, y + 16, 14, 'EDE6D4', 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, 'A29A88', 'r', false, 'Liberation Sans') end F.flow({ PAD + 9, y + 22, PAD + 100, y + 20.8, PAD + 220, y + 23, W - PAD, y + 21 }, 'A29A88', 1.6, 0.8) end,
    -- kılıç: kınından yüzdesi kadar çıkar
    bar = function(x, y, w, h, pct, c, ghost) local l = w * pct / 100 F.flow({ x + 13, y + 7, x + w * 0.5, y + 5, x + w, y + 7 }, '5A5344', 1.4) if ghost > pct then clip(x, y, w * ghost / 100, h, function() F.flow({ x + 13, y + 7, x + w * 0.5, y + 5, x + w, y + 7 }, c, 2, 0.5) end) end if l > 14 then clip(x, y, l, h, function() F.flow({ x + 13, y + 7, x + w * 0.5, y + 5, x + w, y + 7 }, c, 3.4) end) end rrect(x, y + 5.4, 12, 3.4, 1, c) for i = 0, 2 do dot(x + 2.6 + i * 3.4, y + 7, 0.9, ink) end oval(x + 13, y + 7, 1.7, 4, 'DACBA4') end,
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, 'A69E8C' }, { 1, 'E6DDC8' } }) for s = -1, 1, 2 do for i = 0, 3 do local k = 1 - i * 0.24 local x = 302 + s * (118 - i * 26) local h_ = 118 * k at(x, 178 - (1 - k) * 34, 0, s * k, k, function() rect(-22, -72, 48, 74, i % 2 == 0 and '3A362E' or '4E493E') for q = 0, 6 do rect(-20 + q * 6.6, -50, 2, 48, '7A7362') end F.blob({ -46, -66, -24, -90, 30, -92, 34, -74, 0, -74 }, ink) rect(-34, -56, 9, 34, i % 2 == 0 and paper_ or 'C8402E') end) end end
        rect(0, 176, W, 26, '9A917C') poly({ 262, 144, 342, 144, 440, 202, 150, 202 }, 'B8AE98') for i = 0, 3 do F.man(276 + i * 17, 150, 0.36, '3A362E') end
        at(302, 196, 0, 1.95, 1.95, function() F.blob({ -10, 0, -8, -20, 8, -20, 12, 0, 1, -3 }, '5E584A') F.blob({ -8, -19, -10, -36, -4, -41, 5, -41, 10, -36, 8, -19 }, ink) rect(-8, -22, 16, 3, 'DACBA4') F.blob({ -9, -36, -17, -25, -10, -18, -3, -26 }, ink) F.blob({ 9, -36, 15, -27, 7, -20, 2, -27 }, ink) dot(0, -46, 5, 'B8A888') F.blob({ -5.6, -45, -5, -51, 0, -53, 5, -51, 5.6, -45, 0, -48 }, ink) line({ 0, -52, -4, -58 }, ink, 2.6) line({ -17, -14, 11, -25 }, ink, 2) dot(3, -33, 2.4, 'EDE6D4') end)
        local t, r = second(), random(661) for i = 1, 30 do local x, y = (r(0, 460) + t * r(8, 20)) % 460 - 20, r(120, 200) F.flow({ x, y, x + 10, y - 2, x + 22, y + 1 }, 'F4ECD8', 1.4, 0.6) end for i = 1, 7 do local x = (r(170, 460) + t * 12) % 460 oval(x, r(96, 190), 3.4, 1.8, ink, 0.8, t + i) end
        F.veil('CDC4AE', 196, 202, 0.9) F.stamp(PAD - 2, 72, { size = 56, c = ink, c2 = 'A8301E', c3 = ink, sub = 'Noto Serif CJK JP' }) for i, q in ipairs({ { 38, 186 }, { 76, 186 }, { 57, 160 } }) do rrect(q[1] - 17, q[2] - 13, 34, 25, 5, '8E7A5A') for k = 0, 2 do rect(q[1] - 17, q[2] - 9 + k * 8, 34, 1.4, '4E4330') end text('酒', q[1], q[2] + 5.4, 14, ink, 'c', true, 'Noto Serif CJK JP') end
    end, paper = F.fade('302D27', '151310'),
}
