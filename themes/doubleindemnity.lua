-- Double Indemnity (1944): jaluzi gölgeleri, diktafon silindiri, poliçe
local _ENV = F.env()
theme {
    font = 'URW Bookman', data = 'Liberation Sans', radius = 2,
    text = 'EDEBE4', dim = '9C9A92', label = 'D9D2BC', accent = 'F4E4B0', warn = 'E0AA5A', crit = 'E8705C',
    bars = { 'E9E4D4', 'B4B8B6', 'D0B47A', '86867F', 'D8845A' }, net = { 'E9E4D4', 'D0B47A' },
    names = { system = 'Pacific All-Risk', net = 'Dictaphone', io = 'Claims Department', proc = 'Straight Down the Line', weather = 'Honeysuckle Air' }, title_h = 26,
    title = function(y, name, note) for i = 0, 4 do rect(PAD, y + 3 + i * 4.4, 330 - i * 34, 2.2, 'EDEBE4', 0.09) end text(name, PAD, y + 16.5, 16, 'EDEBE4', 'l', true) if note then text(note, W - PAD, y + 16, 10.5, '9C9A92', 'r', false, 'Liberation Sans') end end,
    -- jaluzi: ışık alan kısım
    bar = function(x, y, w, h, pct, c, ghost) for i = 0, 3 do local X, Y = x + (3 - i) * 1.2, y + 0.6 + i * 2.7 rect(X, Y, w - 4, 1.8, '46453F') if ghost > pct then rect(X, Y, (w - 4) * ghost / 100, 1.8, c, 0.4) end rect(X, Y, (w - 4) * pct / 100, 1.8, c) end end,
    clip = true, header_h = 200,
    header = function()
        rect(0, 0, W, 200, '1B1A18') poly({ 196, 14, 398, 0, 398, 172, 196, 186 }, '3A3934') for i = 0, 17 do poly({ 196, 18 + i * 9.4, 398, 4 + i * 9.4, 398, 9.4 + i * 9.4, 196, 23.4 + i * 9.4 }, 'EDE6D0', 0.86) end
        at(320, 188, 0, 2.9, 2.9, function() local c = '0D0C0B' F.blob({ -16, 5, -14, -20, -6, -28, 6, -28, 15, -20, 17, 5 }, c) oval(0, -36, 6, 7.6, c) oval(0, -41, 13, 2.5, c, 1, -0.06) F.blob({ -7, -41, -6, -49, 6, -50, 7.6, -42 }, c) end) for i = 0, 5 do F.flow({ 268 - i * 2, 98 - i * 14, 262 + i % 2 * 12, 91 - i * 14, 266 - i * 2, 84 - i * 14 }, 'EDEBE4', 2.4, 0.5 - i * 0.07) end
        rect(0, 184, W, 16, '0D0C0B') at(222, 184, 0, 1, 1, function() rrect(-30, -12, 56, 13, 2, '5E5A50') rect(-20, -24, 34, 9, 'C8B07A') for i = 0, 7 do rect(-20 + (i * 5 + second()) % 34, -24, 1, 9, '5E5A50') end line({ 14, -20, 30, -34 }, 'B9B4A6', 2) poly({ 26, -40, 38, -36, 32, -28 }, 'B9B4A6') end)
        F.stamp(PAD - 2, 72, { size = 58, c = 'EDEBE4', c2 = 'F4E4B0' })
    end, paper = function(h) grad(0, 0, W, h, { { 0, '2C2B27' }, { 1, '141412' } }) for i = 0, 40 do poly({ 0, 230 + i * 26, W, 170 + i * 26, W, 178 + i * 26, 0, 238 + i * 26 }, 'EDE6D0', 0.025) end end,
}
