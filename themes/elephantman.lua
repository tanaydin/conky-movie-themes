-- The Elephant Man (1980): kukuletalı siluet, gaz lambası, karton katedral, duman ve makineler
local _ENV = F.env()
theme {
    font = 'C059', data = 'Lato', radius = 3,
    text = 'EDEAE2', dim = '9C9A93', label = 'D5CDB8', accent = 'FFE7B0', warn = 'DCA660', crit = 'E2745E',
    bars = { 'E6DFC8', 'A7ADB0', 'CDAE78', '848179', 'CC7450' }, net = { 'A7ADB0', 'CDAE78' },
    names = { system = 'The London Hospital', net = 'Whitechapel Road', io = 'The Cardboard Cathedral', proc = 'I Am a Human Being', weather = 'Smoke over London' }, title_h = 28,
    title = function(y, name, note) text(name, PAD + 22, y + 17, 17, 'EDEAE2', 'l', false, nil, true) if note then text(note, W - PAD, y + 16.5, 10.5, '9C9A93', 'r', false, 'Lato') end rect(PAD + 5, y + 9, 5, 12, '848179') poly({ PAD + 1, y + 9, PAD + 14, y + 9, PAD + 11.6, y + 1, PAD + 3.4, y + 1 }, 'FFE7B0') glow(PAD + 7.5, y + 5, 10, 'FFE7B0', 0.8) rect(PAD + 22, y + 23, F.INNER - 22, 0.8, 'D5CDB8', 0.7) end,
    -- kartondan kuleler
    bar = F.cells(8, function(x, y, h, c, a, i) if i % 3 == 1 then rect(x + 1, y + 3.6, 5, h - 3.6, c, a) poly({ x + 1, y + 3.6, x + 3.5, y - 1.4, x + 6, y + 3.6 }, c, a) else rect(x, y + 5, 7, h - 5, c, a) if a == 1 then rrect(x + 2, y + 6.6, 3, h - 6.6, 1.4, '1E1D1B', 0.8) end end end, '46443F', 0.99),
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '2A2A2C' }, { 1, 'A7A49A' } }) F.city(671, 160, 30, 74, '4A4946', 'E9DDB8', 22, 40) for i = 0, 3 do local x = 196 + i * 62 rect(x, 62 + i % 2 * 18, 12, 110, '3A3937') local t = second() for k = 0, 6 do dot(x + 6 + k * 11 + math.sin(t / 5 + k + i) * 3, 56 + i % 2 * 18 - k * 9, 8 + k * 3.4, '1E1E1F', 0.42 - k * 0.045) end end rect(0, 166, W, 36, '2E2D2B') for i = 0, 15 do oval(i * 30, 184 + i % 2 * 8, 13, 3, '47453F') end
        rect(384, 72, 5, 112, '121211') poly({ 372, 72, 401, 72, 396, 46, 377, 46 }, 'FFF0C8') poly({ 373, 46, 400, 46, 386.5, 35 }, '121211') glow(386, 60, 80, 'FFE7B0', 0.75)
        at(298, 194, 0, 1.75, 1.75, function() local c = '121211' F.blob({ -19, 2, -18, -28, -11, -46, 0, -50, 11, -45, 19, -26, 20, 2, 0, 5 }, c) F.blob({ -13, -42, -13, -58, -3, -66, 10, -63, 14, -52, 12, -40, 0, -36 }, 'B8B2A2') rrect(-3, -57, 9, 5.4, 1, c) oval(0, -63, 15, 3.4, c, 1, 0.06) F.blob({ -9, -63, -7, -71, 5, -72, 10, -62 }, c) line({ 16, -16, 24, 4 }, '6A5E48', 2) F.flow({ -11, -34, -9, -16, -14, 0 }, '33322F', 1.2) F.flow({ 7, -36, 9, -18, 8, 0 }, '33322F', 1.2) end)
        F.veil('2E2E2F', 200, 166, 0.75) F.stamp(PAD - 2, 72, { size = 60, c = 'F2EEE4', c2 = 'FFE7B0', c3 = 'E3DFD4' }) at(66, 194, 0, 1, 1, function() local c, d = 'E6DFC8', '8E8874' rect(-38, -22, 60, 22, c) poly({ -42, -22, -8, -38, 26, -22 }, 'C9C0A4') for i = 0, 3 do rrect(-33 + i * 14, -15, 7, 15, 3.4, d) end rect(22, -34, 17, 34, c) poly({ 19, -34, 30.5, -62, 42, -34 }, 'C9C0A4') line({ 30.5, -62, 30.5, -69 }, d, 1.4) line({ 27.5, -66, 33.5, -66 }, d, 1.4) dot(30.5, -24, 4, d) end)
    end, paper = F.fade('2C2B29', '121211'),
}
