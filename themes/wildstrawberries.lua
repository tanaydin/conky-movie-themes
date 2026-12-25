-- Wild Strawberries (1957): ibresiz saat, yaban çilekleri, siyah araba, huş ağaçları, yaşlı profesör
local _ENV = F.env()
local red, ink, birch, moss = 'C8322E', '1E2022', 'F0EFE8', '6E7E6A'
local function berry(x, y, s) F.blob({ x, y + 9 * s, x - 6.4 * s, y + 1 * s, x - 6 * s, y - 4 * s, x, y - 6 * s, x + 6 * s, y - 4 * s, x + 6.4 * s, y + 1 * s }, red) for _, p in ipairs({ { -2.6, -1 }, { 2.4, -1 }, { 0, 2 }, { -1.4, 5 }, { 3, 3 } }) do dot(x + p[1] * s, y + p[2] * s, 0.7 * s, 'F6D88A') end for i = -1, 1 do F.blob({ x, y - 6 * s, x + i * 6 * s - 2 * s, y - 9 * s, x + i * 5 * s, y - 4 * s }, '4E7A3E') end line({ x, y - 6 * s, x + s, y - 11 * s }, '4E7A3E', 1.2 * s) end
theme {
    font = 'Noto Serif Display', data = 'Lato', radius = 3,
    text = '2A2C2C', dim = '7E827C', label = 'A82824', accent = 'B4261F', warn = '94600E', crit = 'BE261C',
    bars = { red, moss, 'B99A5A', '9CA09A', 'CC7848' }, net = { moss, red },
    names = { system = 'Smultronstället', net = 'Letters to Lund', io = 'The Family Chest', proc = 'Passengers', weather = 'Lake Vättern, June' }, title_h = 28,
    title = function(y, name, note) berry(PAD + 7, y + 12, 1) text(name, PAD + 23, y + 17, 17.5, 'A82824', 'l', false, nil, true) if note then text(note, W - PAD, y + 16, 10.5, '7E827C', 'r', false, 'Lato') end F.flow({ PAD + 23, y + 23.4, PAD + 140, y + 22, PAD + 270, y + 24.4, W - PAD, y + 22.6 }, moss, 1) end,
    -- çilek sırası
    bar = F.cells(9, function(x, y, h, c, a) F.blob({ x + 4, y + h, x + 0.4, y + 5, x + 1, y + 3, x + 4, y + 2.4, x + 7, y + 3, x + 7.6, y + 5 }, c, a) if a == 1 then rect(x + 1.6, y + 1.4, 4.8, 1.6, '4E7A3E') dot(x + 3, y + 5.4, 0.6, birch) dot(x + 5.2, y + 6.6, 0.6, birch) end end, 'D3D5CC', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, 'D5DAD6' }, { 1, 'F6F4EA' } }) F.hills(1161, 118, 8, 204, 'BAC3B8', 1, 48, true) rect(0, 142, W, 62, 'A3AF9A') for i, q in ipairs({ { 186, 9 }, { 214, 7 }, { 392, 11 }, { 416, 8 } }) do rect(q[1], -4, q[2], 160 + i * 5, birch) local r = random(1162 + i) for k = 0, 9 do local y = r(0, 150) line({ q[1] + (k % 2 == 0 and 0 or q[2] * 0.4), y, q[1] + (k % 2 == 0 and q[2] * 0.6 or q[2]), y + 1 }, ink, 1.7) end end for i = 0, 7 do oval(180 + i * 35, 6 + i % 2 * 8, 26, 11, '8E9E86', 0.75) end
        at(286, 74, 0, 1, 1, function() rect(-2, 32, 5, 72, ink) line({ 0, -44, 0, -34 }, ink, 3) dot(0, 0, 36, ink) dot(0, 0, 32, birch) for i = 0, 11 do local a = i * 0.5236 line({ math.cos(a) * 24, math.sin(a) * 24, math.cos(a) * 29, math.sin(a) * 29 }, ink, i % 3 == 0 and 3 or 1.3) end dot(0, 0, 3, ink) for _, x in ipairs({ -10, 10 }) do oval(x, 9, 7, 5, ink, 0) end end)
        F.car(326, 184, 0.88, ink, 'classic', { dark = '0E0F10', glass = 'C9D2D0' }) at(236, 186, 0, 1.42, 1.42, function() F.man(0, 0, 1.1, '3A3E40', { coat = true, arm = { 11, -21 } }) dot(0, -41, 5.2, 'E3CDB4') oval(0, -45, 8.6, 1.9, ink) F.wedge(0, -45, 5.4, math.pi, 2 * math.pi, ink) rect(-2.4, -39.4, 5, 1.6, 'F0F0EC') line({ 11, -21, 13, 0 }, '5E4630', 1.6) end)
        F.blob({ -20, 214, -20, 184, 100, 176, 180, 192, 230, 214 }, moss) F.veil('D9DDD6', 184, 144, 0.7) F.stamp(PAD - 2, 72, { size = 60, c = ink, c2 = red, c3 = '2A2C2C', sub = 'Lato' }) for i, q in ipairs({ { 38, 176, 1.5 }, { 66, 184, 1.7 }, { 96, 174, 1.35 }, { 124, 187, 1.2 } }) do F.blob({ q[1] - 9, q[2] - 14, q[1], q[2] - 25, q[1] + 11, q[2] - 14 }, '4E7A3E') berry(q[1], q[2], q[3]) end
    end, paper = F.fade('F8F7F0', 'E4E6DD'),
}
