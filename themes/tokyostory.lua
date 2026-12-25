-- Tokyo Story (1953): deniz kenarında oturan yaşlı çift, taş fenerler, çay takımı, alçak kadraj, tren ve liman
local _ENV = F.env()
local ink, clay, sage, cream = '2A2A28', 'A85A40', '7E9080', 'F4EEDF'
theme {
    font = 'Noto Serif CJK JP', data = 'Lato', radius = 1,
    text = '33322E', dim = '8A8578', label = '8E4630', accent = 'A83E24', warn = '96600E', crit = 'B03020',
    bars = { clay, sage, 'BE9A5A', 'A09A8C', 'D0784A' }, net = { sage, clay },
    names = { system = '東京物語  Tokyo Story', net = '電報  Telegram', io = 'お茶  Tea Set', proc = '家族  Family', weather = '尾道  Onomichi' }, title_h = 27,
    title = function(y, name, note) rect(PAD, y + 4, 3, 15, clay) text(name, PAD + 11, y + 16, 14, '33322E', 'l') if note then text(note, W - PAD, y + 15, 10.5, '8A8578', 'r', false, 'Lato') end rect(PAD, y + 23, F.INNER, 0.8, 'B9B2A2') end,
    -- şoji kafesi
    bar = function(x, y, w, h, pct, c, ghost) F.frame(x, y + 0.6, w, h - 1.2, 0, 'B9B2A2', 0.8) if ghost > pct then rect(x + 1, y + 2, (w - 2) * ghost / 100, h - 4, c, 0.3) end rect(x + 1, y + 2, (w - 2) * pct / 100, h - 4, c) for i = 1, w // 12 do rect(x + i * 12, y + 1, 1, h - 2, cream) end rect(x + 1, y + h / 2 - 0.4, w - 2, 0.9, cream) end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, 'D3D6CC' }, { 1, 'F6EEDA' } }) F.hills(1111, 92, 14, 130, 'A9B3A8', 1, 56, true) F.hills(1112, 106, 8, 130, '8E9C90', 1, 48, true) rect(0, 116, W, 50, 'B9C6C0') for i = 0, 11 do rect(170 + i * 37 % 230, 121 + i * 7 % 40, 30, 1.2, 'F4EEDF', 0.8) end local b = 190 + second() * 0.5 at(b, 122, 0, 1, 1, function() F.blob({ -14, -3, -10, 3, 11, 3, 16, -4 }, ink) rect(-4, -9, 9, 6, ink) for i = 0, 2 do dot(-2 - i * 5, -13 - i * 3, 2 + i, '8A8578', 0.6) end end)
        rect(0, 160, W, 9, 'A39C8C') rect(0, 168, W, 36, '8A8478') for i = 0, 8 do rect(150 + i * 34, 168, 1.2, 36, '6E695E') end for i, q in ipairs({ { 272, '4A5258', false }, { 318, 'B0AA9C', true } }) do at(q[1], 162, 0, 1.45, 1.45, function() F.blob({ -14, 2, -13, -8, -10, -26, 0, -31, 10, -26, 13, -8, 14, 2 }, q[2]) F.blob({ -4, -30, 0, -24, 4, -30, 0, -32 }, cream) dot(0, -37, 6, 'D8B79A') if q[3] then F.blob({ -7, -36, -6, -44, 0, -47, 6, -44, 7, -36, 0, -39 }, '5E5C58') dot(0, -47, 3.4, '5E5C58') rect(-10, -16, 20, 5, clay) else F.blob({ -6.4, -36, -6, -43, 0, -45, 6, -43, 6.4, -36, 0, -40 }, 'D5D2CA') end end) end
        at(392, 160, 0, 1, 1, function() rect(-13, -4, 26, 6, '6E695E') rect(-5, -30, 10, 27, '7E7A6E') poly({ -14, -30, 14, -30, 10, -35, -10, -35 }, '6E695E') rect(-9, -50, 18, 15, '7E7A6E') rect(-5, -47, 10, 9, 'F6D88A') F.blob({ -20, -50, 0, -62, 20, -50, 0, -54 }, '6E695E') dot(0, -62, 3.4, '6E695E') end) line({ 196, 0, 214, 30, 206, 52 }, ink, 2.4) for i, q in ipairs({ { 204, 14 }, { 216, 26 }, { 222, 34 }, { 208, 44 }, { 196, 24 } }) do oval(q[1], q[2], 14, 5, '5E7060', 1, 0.2) end
        F.veil('D9DACD', 188, 160, 0.8) F.stamp(PAD - 2, 72, { size = 54, c = ink, c2 = clay, c3 = ink, sub = 'Noto Serif CJK JP' }) at(52, 186, 0, 1, 1, function() rect(-30, 6, 108, 4, '5E4630') F.blob({ -18, 6, -21, -6, -13, -14, 9, -14, 16, -6, 13, 6 }, ink) line({ 14, -4, 24, -11 }, ink, 3.4) F.flow({ -14, -13, -2, -29, 10, -13 }, '8E785A', 2) rect(-7, -17, 9, 3, ink) for i = 0, 1 do poly({ 36 + i * 22, -6, 52 + i * 22, -6, 49 + i * 22, 6, 39 + i * 22, 6 }, i == 0 and sage or clay) end end)
    end, paper = F.fade('F8F3E6', 'EAE3D2'),
}
