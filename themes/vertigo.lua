-- Vertigo (1958): iç içe dönen spiraller, merdiven boşluğu, Golden Gate, yeşil neon sis
local _ENV = F.env()
local org, green, blk = 'F0501E', '3FD08A', '16110F'
local function spiral(x, y, r, c, lw, n, rot) local p = {} for i = 0, n * 24 do local a = i / 24 * 2 * math.pi + rot local q = r * i / (n * 24) p[#p + 1] = x + math.cos(a) * q p[#p + 1] = y + math.sin(a) * q * 0.94 end line(p, c, lw) end
theme {
    font = 'League Spartan', data = 'Lato', radius = 2,
    text = 'FBEDE2', dim = 'C29A8A', label = 'FF9A72', accent = '6CE8A8', warn = 'F8B44A', crit = 'FF6A4A',
    bars = { org, green, 'F2D8B8', 'A08A84', 'F8A03A' }, net = { green, org },
    names = { system = 'Bell Tower', net = 'Following Madeleine', io = 'Bouquet & Portrait', proc = 'Down the Stairwell', weather = 'San Francisco Fog' }, title_h = 27,
    title = F.icon_title(function(x, y) spiral(x, y, 7.6, org, 1.4, 3, second() * 0.2) end, 'FBEDE2', { size = 16, rule = org }),
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + h / 2 - 0.5, w, 1, '6E4438') local l = w * pct / 100 local function coil(L, a, lw) local p = {} for i = 0, L // 1 do local t = i / 9 * 2 * math.pi p[#p + 1] = x + i + math.sin(t) * 3 p[#p + 1] = y + h / 2 + math.cos(t) * 4.4 end if #p > 4 then line(p, c, lw, a) end end if ghost > pct then coil(w * ghost / 100, 0.35, 1) end coil(l, 1, 1.5) end,
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, org) local t = second() * math.pi / 60 for k = 0, 2 do spiral(306, 102, 128 - k * 6, k == 0 and blk or 'FBEDE2', k == 0 and 5 or 1.2, 6, t + k * 0.35) end dot(306, 102, 12, org)
        at(306, 104, 0.25, 1.3, 1.3, function() line({ -3, 6, -13, 18, -9, 30 }, blk, 6) line({ 4, 6, 16, 14, 24, 26 }, blk, 6) F.blob({ -9, 8, -8, -14, 0, -18, 9, -13, 8, 8 }, blk) line({ -7, -12, -20, -22, -17, -34 }, blk, 5) line({ 7, -12, 21, -14, 29, -25 }, blk, 5) dot(0, -25, 6, blk) end)
        F.blob({ 150, 214, 200, 186, 290, 192, 370, 180, 440, 190, 440, 214 }, 'C83E14') for _, x in ipairs({ 350, 404 }) do rect(x, 146, 5, 50, blk) rect(x + 9, 146, 5, 50, blk) for i = 0, 3 do rect(x, 150 + i * 11, 14, 2, blk) end end F.flow({ 300, 188, 352, 147, 380, 178, 408, 147, 440, 170 }, blk, 1.4) rect(300, 187, 130, 3, blk)
        F.veil(org, 216, 204, 0.98) F.stamp(PAD - 2, 74, { size = 62, c = 'FFF4EA', c2 = blk, c3 = 'FFF4EA' }) spiral(52, 172, 21, blk, 2, 4, -t)
    end, paper = F.fade('3E1E16', '1C0E0B'),
}
