-- The Incredibles (2004): kırmızı kostümlü aile, retro adalar, dev robot, hız çizgileri, i amblemi
local _ENV = F.env()
local red, org, blk, yel, teal = 'E03428', 'F88A2A', '1A1418', 'FFD84A', '2E9AA0'
theme {
    font = 'League Spartan', data = 'Lato', upper = true, radius = 7,
    text = 'FFF4E6', dim = 'D9A08E', label = 'FFCB6A', accent = 'FFE27A', warn = 'FFB43E', crit = 'FFFFFF',
    bars = { org, yel, '5ED0D0', 'C28A7E', 'FF6A5A' }, net = { '5ED0D0', yel },
    names = { system = 'Metroville', net = 'Mirage Calling', io = 'No Capes!', proc = 'The Supers', weather = 'Nomanisan Island' },
    core = function(i) return ({ 'Bob', 'Helen', 'Violet', 'Dash' })[i] or 'Core ' .. i end, title_h = 27,
    title = F.icon_title(function(x, y) oval(x, y, 11, 8.4, blk) oval(x, y, 9.4, 7, org) oval(x, y, 6.6, 7, yel) rect(x - 1.7, y - 1.4, 3.4, 6, blk) dot(x, y - 4, 1.8, blk) end, 'FFF4E6', { size = 15.5, dx = 27, rule = 'F88A2A' }),
    -- hız izi: ince uçlu kuyruk
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + 5, w, 1.6, '6E2420') if ghost > pct then rect(x, y + 4.4, w * ghost / 100, 2.8, c, 0.4) end local l = math.max(8, w * pct / 100) poly({ x, y + 5.6, x + l - 4, y + 1, x + l - 4, y + 10.2 }, c) poly({ x + l * 0.35, y + 2, x + l - 6, y - 0.4, x + l - 6, y + 0.8 }, c, 0.8) poly({ x + l * 0.25, y + 9.6, x + l - 6, y + 10.6, x + l - 6, y + 11.6 }, c, 0.8) dot(x + l - 4, y + 5.6, 4.7, c) dot(x + l - 3, y + 4.6, 1.5, 'FFFFFF') end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, 'F8A83A' }, { 1, 'FFE59A' } }) for i = 0, 17 do if i % 2 == 0 then local a, b = i * 0.349, (i + 1) * 0.349 poly({ 310, 128, 310 + math.cos(a) * 420, 128 + math.sin(a) * 420, 310 + math.cos(b) * 420, 128 + math.sin(b) * 420 }, 'FFF2C0', 0.45) end end F.blob({ 330, 170, 352, 100, 368, 72, 392, 72, 404, 100, 430, 150, 430, 170 }, 'C85A2E') for i = 0, 2 do dot(382 + i * 8, 62 - i * 14, 9 + i * 4, 'A8462A', 0.5) end rect(0, 160, W, 44, teal) for i = 0, 8 do rect(160 + i * 33, 168 + i % 3 * 10, 24, 2, 'BCEFE8', 0.8) end
        local t = second() at(222, 78 + math.sin(t / 2) * 3, 0, 1, 1, function() dot(0, 0, 25, '3A3440') F.wedge(0, 0, 25, math.pi * 1.1, math.pi * 1.7, '5E5668') dot(0, 0, 10, blk) dot(0, 0, 6, red) glow(0, 0, 17, red, 0.7) for i, q in ipairs({ { -22, 12, -38, 34, -30, 62 }, { -10, 22, -16, 46, -4, 68 }, { 12, 22, 22, 44, 14, 68 }, { 23, 10, 40, 26, 38, 54 } }) do F.flow(q, '3A3440', 5) poly({ q[5] - 5, q[6], q[5] + 5, q[6], q[5], q[6] + 10 }, blk) end end)
        for i, q in ipairs({ { 292, 1.65, 1.35 }, { 334, 1.62, 0.85 }, { 368, 1.36, 0.8 }, { 396, 1.05, 0.85 } }) do at(q[1], 196, 0, q[2] * q[3], q[2], function() local run = i == 4 line({ -3, -19, run and -11 or -6, run and -9 or 0 }, red, 6) line({ 3, -19, run and 11 or 6, run and -5 or 0 }, red, 6) line({ -5, -5, -6, 0 }, blk, 6.4) line({ 5, -5, 6, 0 }, blk, 6.4) rect(-7, -22, 14, 5, blk) F.blob({ -6, -18, i == 1 and -12 or -8, -36, 0, -40, i == 1 and 12 or 8, -36, 6, -18 }, red) oval(0, -31, 4.4, 3, org) oval(0, -31, 2.8, 2.6, yel) line({ -8, -35, -13, -26, -7, -20 }, red, 4.4) line({ 8, -35, 13, -26, 7, -20 }, red, 4.4) dot(-7, -20, 2.4, blk) dot(7, -20, 2.4, blk) oval(0, -45, 5, 5.6, 'F6CBA0') F.blob({ -5.6, -45, -5.4, -52, 0, -54, 5.6, -51, 5.4, -46, 0, -49 }, ({ 'E8C46A', '7A3E22', '1E1A2E', 'E8B84A' })[i]) if i == 3 then F.blob({ -6, -50, 6, -50, 7, -36, 3, -40, 4, -46, -5, -46, -5, -37, -7, -37 }, '1E1A2E') end rect(-5, -47, 10, 3, blk) dot(-2, -45.6, 0.9, 'FFFFFF') dot(2, -45.6, 0.9, 'FFFFFF') end) end
        F.veil('FBC15E', 184, 160, 0.7) F.stamp(PAD - 2, 72, { size = 62, c = blk, c2 = 'C81E14', c3 = blk, upper = true }) at(66, 180, 0, 1, 1, function() oval(0, 0, 42, 20, blk) oval(0, 0, 38, 17, red) oval(0, 0, 30, 17, org) oval(0, 0, 19, 17, yel) rect(-4.4, -3, 8.8, 15, blk) dot(0, -9, 4.6, blk) end)
    end, paper = F.fade('A82A20', '4A100E'),
}
