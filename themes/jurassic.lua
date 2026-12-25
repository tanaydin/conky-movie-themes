-- Jurassic Park (1993): titreyen su bardağı, kapı ve meşaleler, kehribar, dinozor silueti, tur aracı
local _ENV = F.env()
local amber, red, green, yel = 'F0A22E', 'D8322A', '3E7A4A', 'F4D03A'
theme {
    font = 'League Spartan', data = 'Lato', upper = true, radius = 5,
    text = 'F6F2DE', dim = '9DB09A', label = yel, accent = 'FFC95A', warn = 'F8A03A', crit = 'FF5E48',
    bars = { red, amber, '6CBE74', '8E9E8C', 'F0763A' }, net = { '6CBE74', red },
    names = { system = 'Isla Nublar', net = 'Perimeter Fence', io = 'DNA in Amber', proc = 'Clever Girls', weather = 'Tropical Storm' },
    core = function(i) return ({ 'Rex', 'Raptor', 'Trike', 'Dilo' })[i] or 'Pen ' .. i end, title_h = 27,
    title = function(y, name, note) for i = 0, 2 do line({ PAD + 1 + i * 5.4, y + 4 + i % 2, PAD - 2 + i * 5.4, y + 19 - i % 2 }, red, 3) end text(name, PAD + 23, y + 16, 15, yel, 'l', true) if note then text(note, W - PAD, y + 15, 10, '9DB09A', 'r', false, 'Lato') end rect(PAD + 23, y + 21, F.INNER - 23, 1, '5E7A5E') end,
    -- elektrikli çit
    bar = function(x, y, w, h, pct, c, ghost) for i = 0, w // 18 do rect(x + i * 18, y, 2, h, '4E604E') end for k = 0, 2 do local Y = y + 2 + k * 3.5 rect(x, Y - 0.5, w, 1, '4E604E') if ghost > pct then rect(x, Y - 0.6, w * ghost / 100, 1.2, c, 0.5) end rect(x, Y - 0.9, w * pct / 100, 1.8, c) end if pct > 4 then local X = x + w * pct / 100 line({ X - 1, y, X + 2, y + 4, X - 2, y + 6, X + 1, y + 11 }, 'FFF6C8', 1.4) end end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '16302E' }, { 1, '5E8A5E' } }) dot(304, 72, 54, 'E9E4A8', 0.85) glow(304, 72, 100, 'E9E4A8', 0.4) for i = 0, 9 do F.tree(178 + i * 28, 176, 1.1 + i % 3 * 0.35, '14241E', '1C3A2A') end
        at(296, 178, 0, 1.18, 1.18, function() local c = '0B1512' F.blob({ -58, -18, -82, -34, -104, -36, -76, -46, -44, -50, -14, -62, 4, -86, 8, -100, 24, -106, 46, -101, 54, -92, 50, -87, 26, -84, 18, -66, 12, -44, -6, -30, -30, -26 }, c) poly({ 24, -87, 52, -85, 44, -77, 24, -80 }, c) for i = 0, 5 do poly({ 28 + i * 4, -88, 31 + i * 4, -88, 29.5 + i * 4, -84 }, 'F6F2DE') end dot(27, -98, 1.7, yel) line({ -22, -34, -10, -18, -22, -8, -14, 0, -4, 0 }, c, 8) line({ -42, -34, -50, -16, -60, -8, -54, 0, -44, 0 }, c, 8) line({ 12, -56, 21, -48, 19, -42 }, c, 3) end)
        for _, x in ipairs({ 188, 408 }) do rect(x - 9, 84, 18, 120, '3A2E22') for i = 0, 5 do rect(x - 9, 90 + i * 20, 18, 1.4, '221A12') end F.flame(x, 84, 1.15) end rect(0, 178, W, 26, '2A2018') F.car(356, 196, 0.72, '4E8A3E', 'sedan') rect(336, 176, 20, 3, red)
        local cx, cy, t = 52, 162, second() % 4 poly({ cx - 20, cy - 24, cx + 20, cy - 24, cx + 16, cy + 26, cx - 16, cy + 26 }, 'DCEFF2', 0.3) poly({ cx - 18.6, cy - 8, cx + 18.6, cy - 8, cx + 16, cy + 25, cx - 16, cy + 25 }, '8ECCE0', 0.75) oval(cx, cy - 8, 18.6, 4.4, 'C9ECF4') for i = 0, 2 do at(cx, cy - 8, 0, 1, 0.24, function() ring(0, 0, 3 + (i * 5 + t * 3) % 15, '3E8AA8', 2) end) end
        at(108, 164, 0.15, 1, 1, function() F.blob({ -16, 6, -14, -14, 2, -22, 16, -10, 15, 10, 0, 20 }, amber) F.blob({ -10, -8, -4, -16, 3, -17, -2, -8 }, 'FFDC8A') line({ -4, 2, 6, 4 }, '4A2408', 2.4) for k = -1, 1 do line({ k * 3 + 1, 3, k * 5 - 1, 11 }, '4A2408', 0.9) end line({ 0, 2, -7, -5 }, '4A2408', 1) line({ 2, 2, 6, -6 }, '4A2408', 1) end)
        F.stamp(PAD - 2, 70, { size = 58, c = 'FBF6DE', c2 = yel, c3 = 'E4ECD8', upper = true })
    end, paper = F.fade('213A2C', '0E1A14'),
}
