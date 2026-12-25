-- Full Metal Jacket (1987): simetrik koğuş, miğfer, mermiler, barış rozeti
local _ENV = F.env()
local olive, bone = '7E8A52', 'EDEBDA'
theme {
    font = 'Liberation Sans Narrow', data = 'Liberation Mono', upper = true, radius = 2,
    text = 'ECEEDC', dim = '9AA085', label = 'C8D08E', accent = 'F4E08E', warn = 'EDA644', crit = 'F2684E',
    bars = { 'B4BE6E', 'D6A44A', 'A8B4A0', '8A8A70', 'E07A44' }, net = { 'A8B4A0', 'D6A44A' },
    names = { system = 'Parris Island', net = 'Stars and Stripes', io = 'Foot Locker', proc = 'Platoon 3092', weather = 'Hue City' },
    core = function(i) return 'Bunk ' .. i end, title_h = 26,
    title = function(y, name, note) for k = 0, 1 do rrect(PAD, y + 3 + k * 8.6, 20, 7, 2.6, 'C2C6B4') dot(PAD + 3, y + 6.5 + k * 8.6, 1, '2A2E1E') rect(PAD + 6, y + 5.6 + k * 8.6, 11, 1.6, '7A806A') end text(name, PAD + 28, y + 16, 15.5, 'C8D08E', 'l', true) if note then text(note, W - PAD, y + 15, 9.5, '9AA085', 'r', false, 'Liberation Mono') end rect(PAD + 28, y + 20.6, INNER - 28, 1, '6A7048') end,
    bar = F.cells(7, function(x, y, h, c, a, i) rect(x, y + 5, 4.6, h - 5, c, a) F.blob({ x, y + 5, x + 0.8, y + 2, x + 2.3, y - 0.4, x + 3.8, y + 2, x + 4.6, y + 5 }, 'D68A5A', a) end, '444A30', 0.6),
    clip = true, header_h = 200,
    header = function()
        rect(0, 0, W, 200, 'C9D0C4') local vx, vy = 296, 86 poly({ 100, 0, vx - 26, vy - 22, vx + 26, vy - 22, 492, 0 }, 'E6EAE0') poly({ 60, 200, vx - 26, vy + 14, vx + 26, vy + 14, 532, 200 }, 'A9B09A') rect(vx - 26, vy - 22, 52, 36, 'B4BCAC') rect(vx - 7, vy - 10, 14, 24, '6A7060')
        for i = 0, 5 do local k = (i / 5) ^ 1.8 for s = -1, 1, 2 do local x, y, z = vx + s * (30 + k * 130), vy + 14 + k * 84, 0.16 + k * 0.95 at(x, y, 0, z * s, z, function() for _, q in ipairs({ -4, 52 }) do rect(q, -70, 3.4, 72, '5E6656') end for _, q in ipairs({ -56, -24 }) do rect(-4, q, 58, 9, 'F4F4EA') rect(6, q + 1, 48, 8, olive) end end) if i > 0 then F.man(x - s * 22 * z, y + 4 * z, z * 1.25, 'F2F2E8') rect(x - s * 22 * z - 5 * z, y - 22 * z, 10 * z, 20 * z, olive) end end poly({ vx - 14 - k * 40, vy - 22 - k * 58, vx + 14 + k * 40, vy - 22 - k * 58, vx + 13 + k * 39, vy - 20 - k * 54, vx - 13 - k * 39, vy - 20 - k * 54 }, 'FFFFFF') end
        F.man(vx, 184, 1.7, '4A5230', { hat = true, coat = true }) F.veil('C3CABC', 210, 200, 0.97)
        F.stamp(PAD - 2, 72, { size = 60, c = '2A2E1E', c2 = '8E4A1A', c3 = '2A2E1E', upper = true }) at(50, 170, 0, 1, 1, function() F.blob({ -28, 8, -26, -10, -12, -21, 10, -21, 25, -10, 28, 8, 0, 12 }, olive) F.flow({ -28, 7, 0, 11, 28, 7 }, '4A5230', 2.4) ring(7, -6, 6, bone, 1.4) line({ 7, -12, 7, 0 }, bone, 1.4) line({ 7, -6, 3, -1.6 }, bone, 1.4) line({ 7, -6, 11, -1.6 }, bone, 1.4) rect(-22, -4, 13, 5, 'E8E2C8') end)
    end, paper = F.fade('30351F', '161A10'),
}
