-- Logan (2017): çöl yolu, üç çizik izi, çocuk ve adam gün batımında, su kulesi, X haç
local _ENV = F.env()
local rust, sand, blk, bone = 'D8622E', 'E8C08A', '15110E', 'F2E8D8'
local function claw(x, y, s, c) for i = 0, 2 do F.blob({ x + i * 9 * s, y, x + i * 9 * s + 4 * s, y + 9 * s, x + i * 9 * s - 7 * s, y + 44 * s, x + i * 9 * s - 4 * s, y + 18 * s }, c) end end
theme {
    font = 'Lato', data = 'Lato', upper = true, radius = 1,
    text = bone, dim = 'A7947E', label = sand, accent = 'FFCF94', warn = 'EDA03E', crit = 'F2553A',
    bars = { rust, sand, 'A9B4B0', '85786A', 'E03A26' }, net = { 'A9B4B0', rust },
    names = { system = 'El Paso, 2029', net = 'Eden Coordinates', io = 'Adamantium', proc = 'X-23', weather = 'North Dakota Sundown' }, title_h = 27,
    title = function(y, name, note) for i = 0, 2 do poly({ PAD + 5 + i * 6, y + 2, PAD + 7.6 + i * 6, y + 2.6, PAD + 1 + i * 6, y + 21 }, rust) end text(name, PAD + 30, y + 16, 15, bone, 'l', true) if note then text(note, W - PAD, y + 15, 9.5, 'A7947E', 'r') end rect(PAD + 30, y + 21.4, F.INNER - 30, 1, '6E5A48') end,
    -- eğik pençe izleri
    bar = F.cells(6.6, function(x, y, h, c, a) poly({ x + 5, y - 0.4, x + 6.6, y + 0.4, x + 1, y + h + 0.6, x + 0.4, y + h }, c, a) poly({ x + 5, y - 0.4, x + 6.6, y + 0.4, x + 4.4, y + 6, x + 2.8, y + 5 }, c, a) end, '40352B'),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '7A3A26' }, { 0.6, 'E88A42' }, { 1, 'FFDCA0' } }) dot(300, 128, 38, 'FFF0C4') glow(300, 128, 140, 'FFE6AC', 0.85) F.hills(1061, 128, 10, 204, '8E4A2A', 1, 46) rect(0, 144, W, 60, '5E3420') poly({ 292, 144, 308, 144, 402, 204, 208, 204 }, '2E2420') for i = 0, 3 do local y = 148 + i * i * 5 + i * 3 poly({ 299, y, 301, y, 302 + i, y + 4 + i * 2, 298 - i, y + 4 + i * 2 }, sand) end
        at(392, 146, 0, 1, 1, function() for _, x in ipairs({ -14, -5, 5, 14 }) do line({ x * 0.7, -46, x, 0 }, blk, 2) end line({ -13, -10, 13, -30 }, blk, 1) line({ 13, -10, -13, -30 }, blk, 1) rect(-16, -76, 32, 31, blk) poly({ -19, -76, 0, -89, 19, -76 }, blk) end) for i = 0, 4 do rect(196 + i * 21, 132, 2, 14, blk) end line({ 190, 136, 284, 136 }, blk, 0.8) line({ 190, 141, 284, 141 }, blk, 0.8)
        at(286, 186, 0, 1.75, 1.75, function() F.man(0, 0, 1.12, blk, { coat = true }) F.blob({ -6, -39, -8, -48, -2, -46, 3, -46, 8, -48, 6, -39 }, blk) for i = 0, 2 do line({ -10 - i * 1.4, -17, -13 - i * 2.2, -4 }, 'E3E6E6', 0.9) end end) at(328, 188, 0, 1.45, 1.45, function() F.man(0, 0, 0.88, blk) F.blob({ -6, -24, -6, -35, 0, -39, 6, -35, 6, -24 }, blk) line({ -4, -19, -11, -13 }, blk, 3) for i = 0, 1 do line({ 7 + i * 1.4, -13, 11 + i * 2, -3 }, 'E3E6E6', 0.8) end end)
        F.veil('B8602E', 190, 144, 0.35) F.stamp(PAD - 2, 72, { size = 62, c = 'FFF6E4', c2 = blk, c3 = 'FFF0DA', upper = true }) at(52, 196, 0, 1, 1, function() F.blob({ -28, 8, -20, -4, 20, -4, 28, 8 }, '3A2218') at(0, -20, 0.1, 1, 1, function() line({ -11, -16, 11, 16 }, bone, 5) line({ 11, -16, -11, 16 }, bone, 5) line({ -4, 0, 4, 0 }, '8E6A4A', 3) end) end) claw(104, 152, 1, blk)
    end, paper = F.fade('33251B', '130E0A'),
}
