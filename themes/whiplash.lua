-- Whiplash (2014): sahne ışığında davul seti, ziller, 215 vuruşluk metronom
local _ENV = F.env()
local gold, amber, blood = hex('F2C050'), hex('E08A2A'), hex('D23B2C')
theme {
    font = 'Lato Black', data = 'Lato',
    text = hex('F8EED8'), dim = hex('B39A74'), label = gold, accent = hex('FFD878'), warn = hex('FF9A3A'), crit = hex('FF6450'),
    bars = { gold, amber, hex('C9A06A'), hex('9C8A70'), blood }, net = { gold, blood },
    names = { system = 'Caravan', net = 'Not Quite My Tempo', io = 'Sheet Music', proc = 'Studio Band', weather = 'Outside Carnegie Hall' },
    core = function(i) return ({ 'Snare', 'Kick', 'Ride', 'Hi-hat' })[i] or 'Tom ' .. i end, title_h = 25,
    title = function(y, name, note) text(name:upper(), PAD, y + 15, 13.5, gold) if note then text(note, W - PAD, y + 15, 10.5, hex('B39A74'), 'r', false, 'Lato') end line({ PAD, y + 20.5, W - PAD - 6, y + 20.5 }, hex('C99A5A'), 2) oval(W - PAD - 3, y + 20.5, 4, 2, hex('E9C48A')) end,
    -- ses kaydı dalgası gibi vuruşlar
    bar = F.cells(4, function(x, y, h, c, a, i) local k = a == 0.9 and 2 or 2.5 + math.abs(math.sin(i * 1.9) * math.cos(i * 0.7)) * 9 rrect(x, y + h / 2 - k / 2, 2.4, k, 1.2, c, a) end, hex('5A4426'), 0.9),
    clip = true, header_h = 192,
    header = function()
        rect(0, 0, W, 192, hex('0D0906')) poly({ 250, -10, 330, -10, 430, 192, 170, 192 }, hex('FFD88A'), 0.13) glow(296, 110, 150, hex('E8962E'), 0.55) oval(296, 176, 130, 14, hex('5A3A16'))
        local hit = second() % 2
        dot(296, 134, 40, hex('7A1E16')) dot(296, 134, 34, hex('F4EAD2')) ring(296, 134, 40, hex('D8DCE0'), 3) for i = 0, 7 do local a = i * math.pi / 4 dot(296 + math.cos(a) * 40, 134 + math.sin(a) * 40, 2.4, hex('D8DCE0')) end text('215', 296, 141, 19, hex('7A1E16'), 'c')
        for _, q in ipairs({ { 268, 84, 21, 17 }, { 322, 84, 21, 17 }, { 364, 132, 25, 26 }, { 226, 122, 21, 12 } }) do rect(q[1] - q[3], q[2], 2 * q[3], q[4], hex('8E2A1E')) oval(q[1], q[2] + q[4], q[3], 5, hex('6A1A12')) oval(q[1], q[2], q[3], 5.5, hex('F4EAD2')) at(q[1], q[2], 0, 1, 1, function() ring(0, 0, 0.1, gold, 0.1) end) rect(q[1] - q[3], q[2] + q[4] - 2, 2 * q[3], 2, hex('D8DCE0')) end
        for _, q in ipairs({ { 218, 60, -0.16, 32 }, { 374, 54, 0.2, 36 }, { 196, 104, 0, 20 } }) do line({ q[1], q[2], q[1] + (q[1] < 290 and -6 or 6), 180 }, hex('8A8E92'), 1.8) at(q[1], q[2], q[3] + hit * 0.05, 1, 1, function() oval(0, 0, q[4], 4.5, gold) oval(0, -1, q[4] * 0.6, 2.4, hex('FFE9A8')) dot(0, -3, 3, amber) end) end
        line({ 246, 40, 266, 82 - hit * 5 }, hex('E8C48E'), 2.6) line({ 346, 40, 326, 80 - (1 - hit) * 5 }, hex('E8C48E'), 2.6)
        F.stamp(PAD - 2, 74, { size = 56, c = hex('FFF3D8'), c2 = gold, c3 = hex('D9C6A0'), sub = 'Lato', tail = ', again' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('1D130B') }, { 1, hex('100A06') } }) for y = 200, h, 110 do for i = 0, 4 do rect(0, y + i * 7, W, 0.6, gold, 0.05) end end end,
}
