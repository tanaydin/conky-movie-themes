-- The Sound of Music (1965): yemyeşil tepede dönen kadın, Alpler, nota basamakları, gitar kutusu, perdeden elbiseler
local _ENV = F.env()
local green, sky, blue, brown, red = '6EB04A', '8ECDF0', '3E6EA8', '7A5236', 'D8503E'
theme {
    font = 'C059', data = 'Quicksand', radius = 11,
    text = '2A3E34', dim = '72897A', label = '3E7E2E', accent = 'B83E2A', warn = '9A6200', crit = 'C42C1E',
    bars = { green, '4E90CC', 'E0A834', '8EA294', 'E0705A' }, net = { '4E90CC', green },
    names = { system = 'Nonnberg Abbey', net = 'Sixteen, Going on Seventeen', io = 'The Guitar Case', proc = 'Seven Children', weather = 'The Hills, Salzburg' },
    core = function(i) return ({ 'Do', 'Re', 'Mi', 'Fa', 'Sol', 'La', 'Ti', 'Do' })[i] or 'Core ' .. i end, title_h = 29,
    title = function(y, name, note) text(name, PAD, y + 15.5, 16.5, '3E7E2E', 'l', true, nil, true) if note then text(note, W - PAD, y + 14.5, 10.5, '72897A', 'r', false, 'Quicksand') end for k = 0, 2 do rect(PAD, y + 20 + k * 2.6, F.INNER, 0.7, '9AB08E') end for i = 0, 6 do local X, Y = PAD + 204 + i * 26, y + 25.4 - i % 4 * 1.5 oval(X, Y, 2.7, 2, i % 2 == 0 and blue or red, 1, -0.4) line({ X - 2.2, Y, X - 2.2, Y + 5 }, i % 2 == 0 and blue or red, 0.9) end end, note_y = 14,
    -- çıkan notalar
    bar = F.cells(8, function(x, y, h, c, a, i) local o = 3 - i % 4 oval(x + 3, y + 6 + o, 2.7, 2, c, a, -0.4) line({ x + 5.2, y + 5.6 + o, x + 5.2, y - 0.6 + o }, c, 1.1, a) end, 'C6D8C2'),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '6EB8E8' }, { 1, 'EAF6F4' } }) F.cloud(212, 32, 0.9, 'FFFFFF', 0.95) F.cloud(376, 24, 0.8, 'FFFFFF', 0.95) for i, q in ipairs({ { 196, 60, 62 }, { 254, 44, 74 }, { 326, 52, 66 }, { 396, 38, 78 } }) do poly({ q[1] - q[3], 150, q[1], q[2], q[1] + q[3], 150 }, i % 2 == 0 and '8AA6BE' or '9CB6CA') poly({ q[1] - 15, q[2] + 20, q[1], q[2], q[1] + 15, q[2] + 20, q[1] + 6, q[2] + 16, q[1], q[2] + 23, q[1] - 7, q[2] + 16 }, 'FFFFFF') end F.hills(1121, 132, 9, 204, '9ACB74', 1, 60, true) for i = 0, 6 do F.pine(180 + i * 38, 142 + i % 2 * 4, 0.7, '4E8A4A') end rect(396, 108, 10, 28, 'FFFFFF') F.blob({ 394, 108, 396, 98, 401, 94, 406, 98, 408, 108 }, '6E8A7A') F.blob({ -20, 214, -20, 176, 90, 164, 210, 158, 310, 148, 430, 166, 430, 214 }, green)
        at(306, 156, math.sin(second() / 2) * 0.05, 1.4, 1.4, function() line({ -3, -9, -7, 0 }, 'F2CCA8', 3) line({ 3, -9, 8, -1 }, 'F2CCA8', 3) local s = math.sin(second()) * 3 F.blob({ -6, -24, -24 - s, -8, -14, -4, 0, -7, 15, -4, 25 - s, -9, 6, -24 }, '5E6A74') F.blob({ -7, -13, 8, -13, 13, -5, -11, -5 }, 'F6EFDC') F.blob({ -7, -22, -7, -35, 0, -38, 7, -35, 7, -22 }, '3E4A54') rect(-5, -37, 10, 5, 'FFFFFF') line({ -6, -34, -18, -37, -29, -45 }, '3E4A54', 3.4) line({ 6, -34, 18, -37, 29, -45 }, '3E4A54', 3.4) dot(-30, -46, 2, 'F2CCA8') dot(30, -46, 2, 'F2CCA8') dot(0, -43, 5.2, 'F2CCA8') F.blob({ -6, -42, -6, -49, 0, -51, 6, -49, 6, -42, 0, -46 }, 'D89A4A') end)
        for i = 0, 6 do local x = 206 + i * 34 if i ~= 3 then F.man(x, 192 + i % 2 * 5, 0.78 - i * 0.045, ({ '6E9A4A', '8EB86A' })[i % 2 + 1], { dress = i % 2 == 0, arm = { 9, -30 } }) for k = 0, 1 do dot(x, 184 - k * 7, 1.2, 'FFFFFF') end end end local r = random(1122) for i = 1, 30 do dot(r(0, W), r(180, 203), 1.7, ({ 'FFFFFF', 'F8D84A', red })[i % 3 + 1]) end
        F.veil('9AD0EC', 184, 150, 0.7) F.stamp(PAD - 2, 72, { size = 58, c = 'FFFFFF', c2 = 'B83E2A', c3 = '24422E', sub = 'Quicksand' }) at(56, 178, -0.12, 1, 1, function() F.blob({ -36, 0, -34, -13, -20, -16, -8, -9, 8, -15, 20, -11, 24, -4, 48, -5, 52, 0, 48, 5, 24, 4, 20, 11, 8, 15, -8, 9, -20, 16, -34, 13 }, brown) ring(-4, 0, 6, 'D8B07A', 1.4) rrect(-4, -20, 13, 7, 3, 'D8B07A') end)
    end, paper = F.fade('F8FBF0', 'E3EFDC'),
}
