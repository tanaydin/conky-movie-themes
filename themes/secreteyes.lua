-- The Secret in Their Eyes (2009): dava dosyaları, daktilodaki eksik A, stadyum ışıkları, gözler, tren
local _ENV = F.env()
local org, teal, blk = 'E0904A', '4E8A92', '16181A'
theme {
    font = 'Courier 10 Pitch', data = 'Lato', radius = 3,
    text = 'EFE8DA', dim = 'A39A8A', label = 'E6BC84', accent = 'FFD69A', warn = 'E8A24A', crit = 'EE6A52',
    bars = { org, teal, 'D8CDB0', '8C887E', 'CC5A40' }, net = { teal, org },
    names = { system = 'Tribunales', net = 'A Pasión Never Changes', io = 'Expediente Morales', proc = 'Los Sospechosos', weather = 'Buenos Aires, 1974' }, title_h = 27,
    title = function(y, name, note) poly({ PAD - 4, y + 4, PAD + 50, y + 4, PAD + 57, y + 0, PAD - 4, y + 0 }, 'C8A878') rect(PAD - 4, y + 3, F.INNER + 8, 19, 'C8A878') text(name, PAD + 4, y + 17, 14.5, '2A1E12', 'l', true) if note then text(note, W - PAD - 2, y + 16.5, 10.5, '5A4630', 'r', false, 'Lato') end end,
    -- gözler: yüzdeye kadar açık
    bar = F.cells(13, function(x, y, h, c, a) if a == 1 then F.blob({ x, y + 5.5, x + 5.5, y + 1.6, x + 11, y + 5.5, x + 5.5, y + 9.4 }, 'F4EEDF') dot(x + 5.5, y + 5.5, 3.1, c) dot(x + 5.5, y + 5.5, 1.4, blk) else F.flow({ x, y + 5, x + 5.5, y + 7.6, x + 11, y + 5 }, c, 1.3, a) end end, '6A6256', 0.95),
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '12201E' }, { 1, '3E5A4A' } }) for _, x in ipairs({ 204, 396 }) do line({ x, 122, x, 26 }, blk, 4) rect(x - 19, 12, 38, 17, blk) for j = 0, 1 do for i = 0, 3 do dot(x - 14 + i * 9.4, 17 + j * 7.6, 2.8, 'FFFBE0') end end glow(x, 21, 60, 'FFFBE0', 0.8) end poly({ 196, 28, 214, 28, 330, 180, 210, 180 }, 'FFFBE0', 0.12) poly({ 386, 28, 404, 28, 390, 180, 270, 180 }, 'FFFBE0', 0.12)
        F.blob({ 170, 132, 230, 96, 300, 88, 370, 96, 430, 132, 430, 162, 170, 162 }, '1E2E2C') local r, t = random(701), second() for i = 1, 230 do local x = r(176, 424) local y = r(104 - math.sin((x - 176) / 248 * math.pi) * 8, 146) dot(x, y - (i + t) % 5 % 2, 1.8, ({ 'E9E4D8', '7EC4EC', org, '3A4A4C' })[i % 4 + 1]) end rect(170, 150, 250, 52, '4E8A4A') for i = 0, 3 do rect(170 + i * 66, 150, 33, 52, '589652') end line({ 170, 168, 420, 168 }, 'FFFFFF', 1.4, 0.8) at(300, 186, 0, 1, 0.3, function() ring(0, 0, 38, 'FFFFFF', 2.4, 0.8) end)
        for i, q in ipairs({ { 256, 1.05, '7EC4EC' }, { 330, 1, 'E9E4D8' } }) do F.man(q[1], 194, q[2], q[3], { arm = { 18, -12 } }) end dot(294, 194, 3.4, 'FFFFFF') F.veil('16282A', 190, 202, 0.85)
        F.stamp(PAD - 2, 72, { size = 54, c = 'F6F0E2', c2 = org, c3 = 'E6DFD0' }) at(70, 172, -0.05, 1, 1, function() rect(-46, -19, 92, 40, 'EFE6CC') text('TE MO', 0, 5, 20, '2A241C', 'c', true) if second() % 4 < 2 then text('A', 27, 5, 20, 'C83A2E', 'l', true) end rect(-38, 12, 60, 1.6, 'B9AC8E') end)
    end, paper = F.fade('2E2C28', '151412'),
}
