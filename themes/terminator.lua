-- The Terminator (1984): kırmızı tarama gözü, metal kafatası, şimşek küresi, hidrolik pres, 1984 terminal yazısı
local _ENV = F.env()
local red, steel, blue, blk = 'FF2E2A', 'A9BCCB', '4E8AE0', '07090E'
theme {
    font = 'Liberation Mono', data = 'Liberation Mono', upper = true, radius = 0,
    text = 'E9EEF2', dim = '8494A4', label = 'FF7A70', accent = 'FF9A90', warn = 'FFAA48', crit = 'FF4038',
    bars = { red, steel, blue, '6E7E8E', 'FF9A4A' }, net = { blue, red },
    names = { system = 'Cyberdyne 101', net = 'Skynet Uplink', io = 'Neural Net CPU', proc = 'Target List', weather = 'Los Angeles, 1984' },
    core = function(i) return 'Scan ' .. i end, title_h = 27,
    title = function(y, name, note) text('>', PAD, y + 16, 15, red, 'l', true) text(name, PAD + 15, y + 16, 14, 'E9EEF2', 'l', true) if second() % 2 == 0 then rect(PAD + 19 + #name * 8.5, y + 5, 8, 13, red) end if note then text(note, W - PAD, y + 15, 9.4, '8494A4', 'r') end rect(PAD, y + 21.6, F.INNER, 1, red, 0.7) rect(PAD, y + 20, 26, 3.6, red) end,
    -- hedef tarama çizgisi
    bar = function(x, y, w, h, pct, c, ghost) for i = 0, w // 4 do rect(x + i * 4, y + 3.6, 2.6, 4, '2A323E') end if ghost > pct then rect(x, y + 3.6, w * ghost / 100, 4, c, 0.35) end local l = w * pct / 100 for i = 0, l // 4 do rect(x + i * 4, y + 3.6, 2.6, 4, c) end line({ x + l, y, x + l, y + h }, 'FFFFFF', 1.4) line({ x + l - 5, y, x + l, y }, c, 1.3) line({ x + l - 5, y + h, x + l, y + h }, c, 1.3) glow(x + l, y + 5.6, 8, c, 0.7) end,
    clip = true, header_h = 206,
    header = function()
        grad(0, 0, W, 206, { { 0, '0A1020' }, { 1, '28405E' } }) local t = second() for i = 0, 6 do rect(170 + i * 40, 0, 2, 206, '1E2E46') end for i = 0, 5 do rect(170, 16 + i * 36, 250, 1.4, '1E2E46') end F.city(1151, 206, 20, 50, blk, '4E8AE0', 18, 32) local r = random(t // 2 + 1152) for i = 1, 3 do local x, y = r(180, 230), 0 local p = { x, y } for k = 1, 5 do x, y = x + r(-15, 15), y + r(14, 28) p[#p + 1] = x p[#p + 1] = y end line(p, 'A9D0FF', 5, 0.25) line(p, 'FFFFFF', 1.5) end
        at(318, 106, 0, 1.24, 1.24, function() glow(0, -6, 90, '4E8AE0', 0.5) for i = 0, 2 do rrect(-17 + i * 13, 34, 8, 52, 3, '5E6E7E') rect(-15 + i * 13, 34, 2, 52, 'C9D6E0') end F.blob({ -36, -14, -36, -44, -20, -64, 0, -69, 20, -64, 36, -44, 36, -14, 27, 4, 23, 24, 14, 40, -14, 40, -23, 24, -27, 4 }, steel) F.blob({ -36, -14, -36, -44, -20, -64, 0, -69, -12, -58, -26, -40, -26, -10 }, 'E3EDF4', 0.75) F.blob({ -29, -20, -22, -29, -7, -24, -6, -11, -18, -4, -28, -9 }, blk) F.blob({ 29, -20, 22, -29, 7, -24, 6, -11, 18, -4, 28, -9 }, blk) for _, x in ipairs({ -16, 16 }) do local f = 0.8 + (t % 2) * 0.2 glow(x, -16, 26, red, f) dot(x, -16, 5, red) dot(x, -16, 2.2, 'FFE3E0') end poly({ 0, -7, 5, 7, -5, 7 }, blk) line({ -30, -4, -20, 10 }, '6E7E8E', 2) line({ 30, -4, 20, 10 }, '6E7E8E', 2) rect(-18, 13, 36, 17, blk) for j = 0, 1 do for i = 0, 6 do rrect(-17 + i * 5, 14 + j * 8, 4.2, 7, 1.2, 'E9F0F4') end end dot(-33, -2, 4, '6E7E8E') dot(33, -2, 4, '6E7E8E') end)
        local sy = 20 + t * 5 % 170 rect(214, sy, 206, 1.6, red, 0.8) grad(214, sy - 20, 206, 20, { { 0, red, 0 }, { 1, red, 0.22 } }) for _, q in ipairs({ { 226, 14, 1, 1 }, { 412, 14, -1, 1 }, { 226, 196, 1, -1 }, { 412, 196, -1, -1 } }) do line({ q[1], q[2] + q[4] * 14, q[1], q[2], q[1] + q[3] * 14, q[2] }, red, 2) end
        F.veil(blk, 214, 206, 0.65) F.stamp(PAD - 2, 72, { size = 50, c = 'FFFFFF', c2 = red, c3 = 'D5E0EA', upper = true }) for i = 0, 5 do local v = random(t + i * 17)(1000, 9999) text(string.format('%04d %s', v // 1, ({ 'MATCH', 'SCAN', 'THREAT', 'RANGE', 'POWER', 'ID' })[i + 1]), PAD + (i % 2) * 74, 160 + i // 2 * 14, 9.6, i == t % 6 and 'FFFFFF' or red, 'l', true) end
    end, paper = F.fade('161D29', '07090E'),
}
