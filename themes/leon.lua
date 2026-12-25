-- Léon (1994): yuvarlak gözlük, bere, saksı bitkisi, bir bardak süt
local _ENV = F.env()
local leaf, milk, rust = hex('7FB45A'), hex('F6F1E4'), hex('C8643A')
theme {
    font = 'Ubuntu', data = 'Ubuntu',
    text = hex('EFE8D8'), dim = hex('A89C86'), label = hex('B8D08A'), accent = hex('F2C063'), warn = hex('F0A045'), crit = hex('F26A52'),
    bars = { leaf, milk, rust, hex('9A9AA8'), hex('E08A4A') }, net = { leaf, rust },
    names = { system = 'The Cleaner', net = 'The Hallway', io = 'Little Italy', proc = 'No Women, No Kids', weather = 'Rooftop Lessons' },
    core = function(i) return 'Rule ' .. i end, title_h = 25, title = rule_title(hex('F2C063'), hex('A89C86'), leaf, nil, 15),
    mark = function(i, x, y) oval(x + 4, y - 5, 4.6, 2.2, leaf, i == 1 and 1 or 0.5, -0.6) line({ x + 1, y - 1, x + 7, y - 8 }, hex('3E5A2A'), 0.7) return 15 end,
    -- süt bardağı gibi dolar
    bar = F.tube { r = 3, track = hex('FFFFFF'), ta = 0.10, edge = hex('8E8672'), over = function(x, y, l, h) rect(x, y + 1.5, l, 1.6, hex('FFFFFF'), 0.4) if l > 4 then rect(x + l - 2, y, 2, h, hex('FFFFFF'), 0.7) end end },
    clip = true, header_h = 190,
    header = function()
        grad(0, 0, W, 190, { { 0, hex('C98A4A') }, { 1, hex('8A5230') } }) glow(270, 70, 170, hex('FFDFA0'), 0.6) rect(0, 160, W, 30, hex('4A2C1C')) rect(0, 158, W, 3, hex('E0B070'))
        poly({ 190, 0, 230, 0, 330, 158, 270, 158 }, hex('FFF0C8'), 0.14) poly({ 250, 0, 290, 0, 390, 158, 330, 158 }, hex('FFF0C8'), 0.14)
        poly({ 328, 116, 388, 116, 380, 158, 336, 158 }, hex('B0502E')) rect(323, 108, 70, 11, hex('CC6A40')) rect(323, 117, 70, 2, hex('7A3018'))      -- Aglaonema
        for i, q in ipairs({ { -1.05, 46, 0 }, { -0.62, 60, 1 }, { -0.25, 72, 0 }, { 0.12, 78, 1 }, { 0.5, 66, 0 }, { 0.9, 50, 1 }, { 1.25, 34, 0 }, { -1.35, 32, 1 } }) do at(358, 110, q[1], 1, 1, function() F.blob({ 0, 0, -9, -q[2] * 0.55, 0, -q[2], 9, -q[2] * 0.55 }, q[3] == 1 and hex('3F7A3A') or hex('56964A')) F.blob({ 0, -8, -4, -q[2] * 0.55, 0, -q[2] * 0.9, 4, -q[2] * 0.55 }, hex('B9D89A'), 0.7) line({ 0, 0, 0, -q[2] * 0.92 }, hex('2E5A2A'), 0.9) end) end
        F.blob({ 206, 96, 208, 66, 240, 54, 274, 64, 278, 96, 242, 102 }, hex('23201E')) rrect(204, 90, 76, 13, 5, hex('35302C'))      -- bere ve gözlük, yüz yok
        for _, x in ipairs({ 222, 262 }) do dot(x, 124, 16, hex('120F0E')) ring(x, 124, 16, hex('D8D2C4'), 2) line({ x - 8, 118, x - 1, 113 }, milk, 2.4, 0.7) end curve(238, 122, 240, 117, 244, 117, 246, 122, hex('D8D2C4'), 2)
        poly({ 292, 122, 318, 122, 314, 158, 296, 158 }, hex('FFFFFF'), 0.35) poly({ 293, 130, 317, 130, 314, 157, 296, 157 }, milk)
        F.stamp(PAD - 2, 70, { size = 56, c = hex('2A1710'), c2 = hex('FFF0C8'), c3 = hex('2A1710'), tail = ', two glasses of milk' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('2F2620') }, { 1, hex('1A1512') } }) end,
}
