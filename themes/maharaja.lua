-- Maharaja (2024): berber koltuğu, metal çöp kovası Lakshmi, altın zincir, güneş gözlükleri, kırmızı ayak izleri
local _ENV = F.env()
local red, gold, green, blk, bone = 'D83A28', 'F0B840', '3E8A6A', '17110E', 'F6EAD6'
theme {
    font = 'League Spartan', data = 'Lato', radius = 6,
    text = bone, dim = 'B29C84', label = gold, accent = 'FFE08E', warn = 'F2A03A', crit = 'F5583E',
    bars = { gold, 'E0593E', '5EB890', '94836E', 'F0884A' }, net = { '5EB890', gold },
    names = { system = 'Raman’s Salon', net = 'Police Complaint', io = 'Lakshmi, the Dustbin', proc = 'The Three Men', weather = 'Chennai, K.K. Nagar' }, title_h = 27,
    title = F.icon_title(function(x, y) line({ x - 6, y - 7, x + 5, y + 5 }, 'D5DADC', 2) line({ x + 6, y - 7, x - 5, y + 5 }, 'D5DADC', 2) ring(x - 6, y + 6.4, 2.8, gold, 1.6) ring(x + 6, y + 6.4, 2.8, gold, 1.6) end, bone, { size = 15.5, dx = 27, rule = '6E4E34' }),
    -- berber direği şeritleri
    bar = function(x, y, w, h, pct, c, ghost) rrect(x, y + 1, w, h - 2, 4.4, '44342A') if ghost > pct then rrect(x, y + 1, w * ghost / 100, h - 2, 4.4, c, 0.35) end local l, o = math.max(6, w * pct / 100), second() % 4 * 3 rrect(x, y + 1, l, h - 2, 4.4, c) clip(x + 2, y + 1, math.max(0.1, l - 4), h - 2, function() for i = -1, l // 12 do poly({ x + i * 12 + o, y + h, x + i * 12 + 4 + o, y + h, x + i * 12 + 9 + o, y, x + i * 12 + 5 + o, y }, bone, 0.85) end end) end,
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, '2E6A5E') for j = 0, 5 do for i = 0, 14 do rect(165 + i * 18, 100 + j * 13, 17, 12, (i + j) % 2 == 0 and '3A7A6C' or '347264') end end rect(0, 170, W, 34, '7A3E28') for i = 0, 11 do poly({ i * 38 - 10, 204, i * 38 + 10, 204, i * 38 + 26, 170, i * 38 + 8, 170 }, '8E4C32') end rrect(190, 18, 92, 72, 4, gold) rect(195, 23, 82, 62, 'BCD8D4') poly({ 205, 85, 235, 23, 250, 23, 220, 85 }, 'FFFFFF', 0.4) for i = 0, 5 do glow(196 + i * 16, 14, 10, 'FFE9A8', 1) dot(196 + i * 16, 14, 2.6, 'FFF6D8') end rect(188, 98, 98, 5, '5E3420') for i, c in ipairs({ red, '4E8AC0', gold, bone }) do rrect(196 + i * 17, 82, 8, 16, 2, c) rect(198 + i * 17, 78, 4, 5, blk) end
        at(238, 180, 0, 1.1, 1.1, function() rect(-3, -20, 6, 18, 'B9BEC0') oval(0, 0, 19, 4, 'B9BEC0') rrect(-24, -31, 46, 12, 5, red) rrect(-26, -68, 13, 44, 5, red) rrect(-26, -79, 11, 10, 4, 'A82418') line({ -14, -43, 18, -43 }, 'B9BEC0', 3.4) line({ 16, -43, 16, -30 }, 'B9BEC0', 2.4) poly({ 20, -21, 32, -6, 26, -6, 15, -20 }, 'B9BEC0') end)
        at(344, 186, 0, 1, 1, function() glow(0, -46, 90, gold, 0.55) for i = 0, 15 do local a = i * 0.3927 + second() * 0.03 line({ math.cos(a) * 52, -48 + math.sin(a) * 52, math.cos(a) * 64, -48 + math.sin(a) * 64 }, gold, 2.4, 0.85) end poly({ -31, -78, 31, -78, 25, 2, -25, 2 }, 'A9B0B2') for i = 0, 5 do line({ -25 + i * 10, -76, -20 + i * 8, 0 }, '858D90', 1.6) end oval(0, -78, 33, 7, 'C9CFD0') oval(0, -80, 31, 5.4, '8E9698') rect(-6, -90, 12, 5, 'C9CFD0') rect(-33, -56, 66, 4, 'C9CFD0') F.flow({ -26, -66, -12, -44, 0, -38, 12, -44, 26, -66 }, gold, 3) for i = -3, 3 do F.star(i * 8, -39 - i * i * 2.4, 4.4, i % 2 == 0 and 'F08A2E' or 'FFE08E', 1, 8, 0.6) end dot(0, -50, 3.6, red) end)
        F.stamp(PAD - 2, 72, { size = 60, c = 'FFF8E8', c2 = gold, c3 = 'F0EAD8' }) for i = 0, 4 do at(32 + i * 27, 180 + i % 2 * 10, 1.4, 1, 1, function() oval(0, 0, 4.4, 7, 'E0593E') oval(0, 9, 3.4, 3.6, 'E0593E') end) end at(76, 160, 0, 1, 1, function() rrect(-28, -5, 24, 13, 6, blk) rrect(4, -5, 24, 13, 6, blk) line({ -5, -1, 5, -1 }, gold, 2) line({ -22, -2, -14, -2 }, 'FFFFFF', 1.6, 0.7) line({ 10, -2, 18, -2 }, 'FFFFFF', 1.6, 0.7) end)
    end, paper = F.fade('3A2618', '170E09'),
}
