-- M (1931): omuzda tebeşirle yazılmış M, balon, uzayan gölge, duvar ilanı, ıslık notaları
local _ENV = F.env()
local chalk = 'EDEAE0'
theme {
    font = 'P052', data = 'Liberation Sans', radius = 1,
    text = 'ECE8DC', dim = 'A09B8D', label = 'D9D2BE', accent = 'FFF4CC', warn = 'DDA95E', crit = 'E4705A',
    bars = { 'EDEAE0', 'B9B4A4', 'CFC09A', '8A867C', 'D0704E' }, net = { 'EDEAE0', 'CFC09A' },
    names = { system = 'Wer Ist Der Mörder?', net = 'Beggars’ Network', io = 'Police Archive', proc = 'The Underworld', weather = 'Berlin' }, title_h = 27,
    title = function(y, name, note) text(name, PAD, y + 17, 17.5, chalk, 'l', true) if note then text(note, W - PAD, y + 16, 10.5, 'A09B8D', 'r', false, 'Liberation Sans') end local r = random(#name) for i = 0, 38 do local x = PAD + i * 10 line({ x, y + 22 + r(-0.7, 0.7), x + 9, y + 22 + r(-0.7, 0.7) }, chalk, r(0.7, 1.8), 0.7) end end,
    -- tebeşir taraması
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + h - 1, w, 0.8, '5A564C') for i = 0, w // 4 - 1 do local p = i * 4 / w * 100 if p < pct then line({ x + i * 4, y + h - 1.4, x + i * 4 + 4 + i % 3, y + 1 + i % 2 }, c, 1.6, 0.95) elseif p < ghost then line({ x + i * 4, y + h - 1.4, x + i * 4 + 4, y + 1 }, c, 1, 0.4) end end end,
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '3A3933' }, { 1, '8E8A7C' } }) for j = 0, 10 do for i = 0, 10 do rect(190 + i * 34 - j % 2 * 17, j * 17, 32.6, 15.6, '9E9A8A', 0.35 + (i * 7 + j * 3) % 5 * 0.05) end end rect(0, 176, W, 26, '2E2D28') for i = 0, 14 do oval(i * 32, 188, 14, 3.4, '4A4840') end
        rect(208, 34, 72, 98, 'E4DCC4') rect(214, 41, 60, 9, '2A2822') for i = 0, 6 do rect(216, 57 + i * 7, 56 - i % 3 * 11, 2.6, '5A5648') end text('10 000', 244, 121, 17, '2A2822', 'c', true)
        poly({ 330, 180, 346, 180, 306, 20, 238, 20 }, '000000', 0) at(262, 186, 0, 2.5, 2.9, function() F.blob({ -10, 0, -11, -26, -6, -36, 6, -36, 11, -26, 9, 0 }, '14130F', 0.62) oval(0, -42, 5, 6, '14130F', 0.62) oval(0, -46, 11, 2, '14130F', 0.62) rrect(-6, -54, 12, 8, 2, '14130F', 0.62) end)
        at(350, 192, 0, 2.6, 2.6, function() F.blob({ -14, 4, -15, -26, -8, -38, 7, -38, 14, -28, 14, 4 }, '1C1B17') oval(0, -44, 6, 7, '1C1B17') oval(0, -48, 12, 2.4, '1C1B17') F.blob({ -7, -48, -6, -56, 6, -56, 7, -48 }, '1C1B17') F.flow({ -9, -16, -8, -30, -2, -21, 4, -31, 6, -16 }, chalk, 2.4) end)
        local b = math.sin(second() / 3) * 5 line({ 212 + b, 170, 206, 196 }, chalk, 0.8) at(212 + b, 152, 0.1, 1, 1, function() oval(0, 0, 11, 14, 'D9D2BE') oval(0, -11, 6, 5, 'D9D2BE') line({ -9, 2, -16, 8 }, 'D9D2BE', 3) line({ 9, 2, 16, 8 }, 'D9D2BE', 3) dot(-3, -5, 1, '1C1B17') dot(3, -5, 1, '1C1B17') end)
        F.veil('33322C', 200, 176, 0.9) F.stamp(PAD - 2, 72, { size = 60, c = chalk, c2 = 'FFF4CC', c3 = 'E0DAC8' }) for i = 0, 5 do local x, y = 26 + i * 25, 160 + math.sin(i * 1.3) * 7 oval(x, y, 3.8, 2.8, chalk, 1, -0.3) line({ x + 3.4, y - 1, x + 3.4, y - 15 }, chalk, 1.4) if i % 2 == 0 then line({ x + 3.4, y - 15, x + 9, y - 10 }, chalk, 1.8) end end
    end, paper = F.fade('2E2C26', '141310'),
}
