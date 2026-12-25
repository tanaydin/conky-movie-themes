-- A Separation (2011): çatlayan apartman camı, iki ayrı pencere, imza, fotokopi ışığı
local _ENV = F.env()
local clay, teal = 'D08A5E', '5E9A96'
theme {
    font = 'Lato', data = 'Lato', radius = 3,
    text = 'F1ECE4', dim = 'A79D90', label = 'E0B892', accent = 'FFC79A', warn = 'EDA94E', crit = 'F07058',
    bars = { clay, teal, 'D9CBAA', '978E86', 'E0704A' }, net = { teal, clay },
    names = { system = 'Family Court', net = 'Two Sides', io = 'Case File', proc = 'Witnesses', weather = 'Over Tehran' }, title_h = 27,
    title = function(y, name, note) text(name, PAD, y + 16, 15.5, 'F1ECE4', 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, 'A79D90', 'r') end rect(PAD, y + 22, 182, 1.6, clay) rect(W / 2 + 8, y + 22, 182, 1.6, teal) line({ W / 2 - 6, y + 24, W / 2 - 1, y + 20, W / 2 + 1, y + 25, W / 2 + 6, y + 20 }, 'F1ECE4', 1) end,
    -- ortadan ayrılan çift şerit
    bar = function(x, y, w, h, pct, c, ghost) for k = 0, 1 do local Y = y + 1 + k * 5.6 rrect(x, Y, w, 3.6, 1.6, '4A423B') if ghost > pct then rrect(x, Y, w * ghost / 100, 3.6, 1.6, c, 0.35) end if pct > 0.5 then rrect(x, Y, math.max(3, w * pct / 100 - k * 5), 3.6, 1.6, c, k == 0 and 1 or 0.7) end end end,
    clip = true, header_h = 200,
    header = function()
        rect(0, 0, W, 200, 'CDBBA4') for i = 0, 10 do for j = 0, 15 do F.frame(j * 30 + i % 2 * 15 - 15, i * 19, 29, 18, 0, 'B9A58C', 0.8) end end
        for i, q in ipairs({ { 196, clay, -1 }, { 310, teal, 1 } }) do rect(q[1] - 5, 25, 100, 150, '6E5644') rect(q[1], 30, 90, 140, 'F4E9CC') grad(q[1], 30, 90, 140, { { 0, 'BFD9DE' }, { 1, 'F6E8C8' } }) clip(q[1], 30, 90, 140, function() F.city(320 + i, 170, 16, 52, 'A8B0A8', 'F4E9CC', 14, 26) at(q[1] + 45 - q[3] * 6, 176, 0, 2.2 * q[3], 2.2, function() local c = '33291F' F.blob({ -13, 5, -12, -16, -5, -23, 6, -23, 12, -16, 13, 5 }, c) if i == 1 then dot(0, -31, 7, 'D8A884') F.blob({ -8, -30, -6, -40, 5, -40, 8, -32, 3, -36, -4, -35 }, c) else F.blob({ -9, -20, -9, -36, 0, -42, 9, -36, 9, -20 }, '7A3A3E') oval(1, -31, 5.4, 6.8, 'E3B794') end end) end) rect(q[1] + 44, 30, 3, 140, '6E5644') end
        line({ 299, 0, 303, 34, 296, 62, 305, 96, 297, 128, 304, 160, 299, 200 }, 'F8F4EC', 2.4) line({ 296, 62, 280, 74, 276, 90 }, 'F8F4EC', 1.4) line({ 304, 96, 322, 88, 330, 70 }, 'F8F4EC', 1.4) F.man(301, 192, 0.95, '8E3A3A', { dress = true })
        F.veil('CDBBA4', 194, 200, 0.95) F.stamp(PAD - 2, 72, { size = 60, c = '3A2E24', c2 = 'A84A22', c3 = '3A2E24' })
    end, paper = F.fade('3A332C', '1D1916'),
}
