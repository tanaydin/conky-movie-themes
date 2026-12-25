-- In the Name of the Father (1993): hücre penceresinden yağan yanan kâğıtlar, baba oğul, yapboz haritası, plak
local _ENV = F.env()
local org, blue, blk, bone = 'F0803A', '5E84A0', '12161C', 'EFE8DA'
theme {
    font = 'Liberation Sans', data = 'Lato', radius = 2,
    text = bone, dim = '96A0A8', label = 'F0B484', accent = 'FFD0A0', warn = 'EDA344', crit = 'F2604A',
    bars = { org, '7EA8C4', '8EB08A', '868E96', 'E0483A' }, net = { '7EA8C4', org },
    names = { system = 'Park Royal', net = 'Belfast, 1974', io = 'Sealed Evidence', proc = 'The Guildford Four', weather = 'Fifteen Years' },
    core = function(i) return 'Cell ' .. i end, title_h = 26,
    title = function(y, name, note) for i = 0, 3 do rect(PAD + i * 5, y + 3, 2, 17, '7EA8C4') end rect(PAD - 1, y + 5, 19, 1.8, '7EA8C4') rect(PAD - 1, y + 16, 19, 1.8, '7EA8C4') text(name, PAD + 27, y + 16, 15, bone, 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, '96A0A8', 'r', false, 'Lato') end rect(PAD + 27, y + 21.6, F.INNER - 27, 1, org, 0.8) end,
    -- duvara çizilen günler
    bar = F.cells(5, function(x, y, h, c, a, i) line({ x + 1.6 + (i * 3 % 3 - 1) * 0.4, y + 0.6, x + 1.6, y + h - 0.6 }, c, 1.9, a) end, '3A444E'),
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, '26313A') for j = 0, 11 do for i = 0, 7 do rect(172 + i * 36 - j % 2 * 18, j * 17, 34.4, 15.4, '34424E', 0.6 + (i + j) % 3 * 0.15) end end rect(236, 16, 128, 92, blk) grad(242, 22, 116, 80, { { 0, '2E4A6E' }, { 1, 'E88A4A' } }) F.city(971, 102, 8, 26, blk, 'FFD08A', 12, 22) local t, r = second(), random(972) clip(242, 22, 116, 80, function() for i = 1, 22 do local x, y = r(244, 356) + math.sin(t / 2 + i) * 5, 22 + (r(0, 84) + t * r(1.4, 4)) % 84 at(x, y, math.sin(t + i), 1, 1, function() rect(-3.4, -2.4, 6.8, 4.8, i % 3 == 0 and 'FFE9B0' or org) end) glow(x, y, 9, org, 0.8) end end) for i = 0, 5 do rect(250 + i * 20, 16, 4.4, 92, '0A0D12') end rect(236, 58, 128, 4, '0A0D12')
        poly({ 242, 108, 358, 108, 414, 204, 196, 204 }, org, 0.13) rect(0, 176, W, 28, '1A222A') rect(186, 154, 74, 6, '5E6E7A') rect(190, 160, 4, 22, '5E6E7A') rect(252, 160, 4, 22, '5E6E7A') rect(188, 147, 70, 8, 'A9B4B4')
        for i, q in ipairs({ { 292, 1.7, '4E6A84' }, { 344, 1.6, '6E6250' } }) do at(q[1], 194, 0, q[2], q[2], function() line({ -3, -20, -4, 0 }, blk, 5.4) line({ 4, -20, 5, 0 }, blk, 5.4) F.blob({ -9, -15, -9, -36, 0, -40, 9, -36, 9, -15 }, q[3]) line({ -8, -34, -12, -18 }, q[3], 4) dot(0, -45, 5, 'E3B896') if i == 1 then F.blob({ -7, -36, -7, -48, 0, -52, 7, -48, 7, -36, 4, -45, -3, -46 }, '3A2418') else F.blob({ -5.6, -45, -5, -50, 5, -50, 5.6, -45, 0, -48 }, 'B9B9B4') line({ -5, -45, 5, -45 }, blk, 0.8) end end) end line({ 303, 140, 332, 142 }, '6E6250', 6)
        F.veil('26313A', 190, 204, 0.75) F.stamp(PAD - 2, 72, { size = 58, c = 'FAF4E8', c2 = org, c3 = 'E3DDD0' }) at(56, 174, 0, 1, 1, function() local C = { '8EB08A', '7EA8C4', 'E8C48A', 'D87A5A', '7EA8C4', '8EB08A' } for j = 0, 1 do for i = 0, 2 do if not (i == 2 and j == 0) then local x, y = -28 + i * 19, -18 + j * 19 rect(x, y, 18.4, 18.4, C[j * 3 + i + 1]) dot(x + 18.4, y + 9, 3.6, C[j * 3 + i + 1]) dot(x + 9, y, 3.4, '26313A') end end end at(34, -20, 0.4, 1, 1, function() rect(-9, -9, 18.4, 18.4, 'E8C48A') dot(0, 9, 3.6, 'E8C48A') end) end)
    end, paper = F.fade('232C35', '0F1318'),
}
