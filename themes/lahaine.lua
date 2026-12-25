-- La Haine (1995): siyah-beyaz banliyö blokları, yanan molotof ve Dünya, üç arkadaş, saat, inek
local _ENV = F.env()
local blk, wht, org = '0D0D0E', 'F2F2F0', 'FF7A2E'
theme {
    font = 'Liberation Mono', data = 'Liberation Mono', radius = 0,
    text = wht, dim = '9A9A9C', label = 'D0D0D0', accent = 'FF9A5A', warn = 'E8A85A', crit = 'FF5A3A',
    bars = { wht, 'B4B4B6', org, '7A7A7E', 'E08A5A' }, net = { wht, org },
    names = { system = 'La Cité', net = 'Jusqu’ici tout va bien', io = 'Terrain Vague', proc = 'Vinz, Hubert, Saïd', weather = 'Dernier RER, Paris' },
    core = function(i) return ({ 'Vinz', 'Hubert', 'Saïd' })[i] or 'Core ' .. i end, title_h = 27,
    title = function(y, name, note) local w_ = #name * 8.1 + 12 rect(PAD, y + 1, math.min(w_, 214), 21, wht) text(name, PAD + 7, y + 16, 12.6, blk, 'l', true) if note then text(note, W - PAD, y + 15.4, 9.4, '9A9A9C', 'r') end line({ PAD, y + 24, W - PAD, y + 24 }, '7A7A7E', 0.9) end,
    -- düşen adam: kat kat pencereler
    bar = F.cells(6, function(x, y, h, c, a) rect(x, y + 0.4, 5, 4.6, c, a) rect(x, y + 6, 5, 4.6, c, a * (a == 1 and 0.72 or 1)) end, '333336'),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '3E3E42' }, { 1, 'B9B9BA' } }) local t = second() for i, q in ipairs({ { 176, 58, 58, 'A0A0A2' }, { 240, 34, 66, '87878A' }, { 314, 66, 48, 'A0A0A2' }, { 366, 26, 60, '78787C' } }) do rect(q[1], q[2], q[3], 150, q[4]) for j = 0, 12 do for k = 0, q[3] // 8 - 1 do local on = (i * 7 + j * 5 + k * 3 + t // 20) % 9 == 0 rect(q[1] + 3 + k * 8, q[2] + 5 + j * 9, 5, 5, on and 'FFFFFF' or '4A4A4E') end end end rect(0, 158, W, 46, '5E5E62')
        at(304, 64, 0, 1, 1, function() dot(0, 0, 32, '26262A') F.blob({ -24, -14, -14, -24, -4, -19, -10, -6, -18, 0, -28, -2 }, 'D0D0D0') F.blob({ 2, -26, 18, -24, 26, -10, 14, -6, 6, -14 }, 'D0D0D0') F.blob({ 4, 0, 18, 2, 14, 20, 6, 24, 2, 10 }, 'D0D0D0') F.blob({ -16, 8, -6, 8, -10, 24 }, 'D0D0D0') glow(22, -20, 34, org, 0.8) F.flame(20, -16, 1.5) F.flame(4, -26, 1.1) end)
        for i, q in ipairs({ { 252, 1.6 }, { 304, 1.72 }, { 356, 1.55 } }) do at(q[1], 200, 0, q[2], q[2], function() line({ -4, -20, -6, 0 }, blk, 6) line({ 4, -20, 6, 0 }, blk, 6) F.blob({ -10, -16, -11, -36, 0, -41, 11, -36, 10, -16 }, ({ '1A1A1C', '3E3E42', '26262A' })[i]) line({ -10, -35, -13, -20, -6, -17 }, ({ '1A1A1C', '3E3E42', '26262A' })[i], 5) line({ 10, -35, 13, -20, 6, -17 }, ({ '1A1A1C', '3E3E42', '26262A' })[i], 5) dot(0, -46, 5.6, ({ 'D9D9D8', '6E6E70', 'B0B0B0' })[i]) if i == 1 then F.wedge(0, -47, 6, math.pi, 2 * math.pi, '4A4A4E') elseif i == 2 then F.wedge(0, -47, 6, math.pi, 2 * math.pi, blk) rect(-10, -30, 20, 2, 'D9D9D8') else F.blob({ -6, -46, -6, -53, 0, -55, 6, -53, 6, -46, 0, -49 }, blk) line({ -10, -28, 10, -28 }, 'D9D9D8', 2.4) end end) end
        F.veil('2E2E32', 186, 204, 0.85) F.stamp(PAD - 2, 72, { size = 50, c = wht, c2 = org, c3 = 'E0E0DF' }) rect(PAD, 158, 116, 30, blk) F.frame(PAD, 158, 116, 30, 0, wht, 1) text(date('%H:%M:') .. string.format('%02d', t), PAD + 58, 179, 19, wht, 'c', true)
    end, paper = F.fade('222224', '0B0B0C'),
}
