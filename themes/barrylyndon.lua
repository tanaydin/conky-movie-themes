-- Barry Lyndon (1975): mum ışığında kumar masası, malikâne parkı, düello, süslü çerçeve
local _ENV = F.env()
local gold, cream, green, blk = 'D8B062', 'F6EBD0', '6E8A62', '231A12'
theme {
    font = 'Bitstream Charter', data = 'P052', radius = 3,
    text = 'F6EBD6', dim = 'B5A184', label = gold, accent = 'FFE2A4', warn = 'E8A44E', crit = 'EA7258',
    bars = { gold, '9AB6C4', 'C86A5A', '95897A', 'E8A05A' }, net = { '9AB6C4', gold },
    names = { system = 'Castle Hackton', net = 'By Courier', io = 'Gambling Debts', proc = 'His Majesty’s Regiment', weather = 'After a Landscape' }, title_h = 29,
    title = function(y, name, note) text(name, PAD, y + 17, 17.5, 'F6EBD6', 'l', false, nil, true) if note then text(note, W - PAD, y + 16.5, 11, 'B5A184', 'r', false, 'P052') end rect(PAD, y + 24, 164, 1, gold) rect(W - PAD - 164, y + 24, 164, 1, gold) for s = -1, 1, 2 do F.flow({ W / 2, y + 24, W / 2 + s * 8, y + 19, W / 2 + s * 15, y + 23, W / 2 + s * 10, y + 27, W / 2 + s * 26, y + 24 }, gold, 1.4) end dot(W / 2, y + 24, 2.2, gold) end, note_y = 16,
    -- üç kollu mum dizisi
    bar = F.cells(9, function(x, y, h, c, a, i) rect(x + 1.6, y + 4.6, 3, h - 4.6, c, a) if a == 1 then F.blob({ x + 1.4, y + 4, x + 3.1, y - 1.6 + (i + second()) % 2 * 0.7, x + 4.8, y + 4, x + 3.1, y + 5 }, 'FFE08A') end rect(x, y + h - 1.4, 6.2, 1.4, c, a) end, '54442F', 0.99),
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, '3E2E1E') rect(176, 12, 234, 178, blk) clip(182, 18, 222, 166, function() grad(182, 18, 222, 166, { { 0, '8EB0BC' }, { 0.6, 'F6E0AE' }, { 1, green } }) F.cloud(222, 50, 1.2, 'FFF6DC', 0.8) F.cloud(356, 38, 1.4, 'FFF6DC', 0.75) F.hills(791, 98, 8, 190, '9AAE84', 1, 40, true) at(292, 112, 0, 1, 1, function() rect(-46, -22, 92, 22, 'E3D2A6') rect(-14, -28, 28, 28, 'EFE2BC') poly({ -18, -28, 0, -39, 18, -28 }, 'C9B684') for i = 0, 7 do rect(-42 + i * 11.6, -16, 4.6, 10, '7E6E50') end end) rect(182, 112, 222, 80, green) F.blob({ 262, 114, 322, 114, 342, 130, 300, 136, 244, 130 }, 'BCD0CC') F.tree(206, 150, 1.9, '4A3A26', '4E6A44') F.tree(396, 146, 1.7, '4A3A26', '5E7A4E')
            for i, q in ipairs({ { 256, 1 }, { 336, -1 } }) do at(q[1], 180, 0, 1.12 * q[2], 1.12, function() line({ -3, -18, -4, 0 }, cream, 4) line({ 3, -18, 5, 0 }, cream, 4) line({ -4, -5, -4, 0 }, blk, 4) line({ 5, -5, 5, 0 }, blk, 4) F.blob({ -7, -12, -7, -34, 0, -38, 7, -34, 5, -16, -2, -14, -11, -6 }, i == 1 and 'B8382A' or '2E4A7A') line({ 5, -33, 15, -34, 21, -34 }, i == 1 and 'B8382A' or '2E4A7A', 3.4) line({ 21, -34, 28, -36 }, blk, 2) dot(0, -43, 4.6, 'F0CDA8') F.blob({ -6, -40, -6, -47, 0, -50, 5, -47, 1, -45, -3, -42 }, 'F6F2E6') poly({ -9, -47, 0, -54, 9, -47 }, blk) end) end end)
        F.frame(179, 15, 228, 172, 2, gold, 7) F.frame(183, 19, 220, 164, 0, 'A87E3A', 1.6) for _, q in ipairs({ { 179, 15 }, { 407, 15 }, { 179, 187 }, { 407, 187 }, { 293, 13 }, { 293, 189 } }) do dot(q[1], q[2], 7, gold) dot(q[1], q[2], 3.4, 'F6DFA0') end
        F.stamp(PAD - 2, 72, { size = 58, c = cream, c2 = gold, c3 = 'E9DCC0', sub = 'P052' }) for i = -1, 1 do local x, y = 66 + i * 27, 166 + math.abs(i) * 6 rect(x - 3, y - 6, 6, 18, cream) F.flame(x, y - 7, 0.6) if i ~= 0 then F.flow({ 66, 190, 66 + i * 17, 190, x, y + 12 }, gold, 2.4) end rect(x - 6, y + 11, 12, 2.4, gold) end rect(64.4, 176, 3.2, 22, gold) oval(66, 199, 17, 3.4, gold)
    end, paper = F.fade('392B1D', '19120C'),
}
