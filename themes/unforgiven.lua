-- Unforgiven (1992): gün batımında yalnız ağaç ve mezar, çiftlik evi, atlılar, kasabada yağmur
local _ENV = F.env()
local org, blk = 'F0843A', '170E0A'
theme {
    font = 'URW Bookman', data = 'Lato', radius = 1,
    text = 'F6E6CC', dim = 'B0977C', label = 'E8AE6E', accent = 'FFCE8A', warn = 'EFA03E', crit = 'EC6246',
    bars = { 'E0904A', '9AAAA4', 'E3CE9E', '8E7E6E', 'D05A34' }, net = { '9AAAA4', 'E0904A' },
    names = { system = 'Big Whiskey, Wyoming', net = 'Coach Road', io = 'Greely’s Saloon', proc = 'Deserves Got Nothin’', weather = 'Hodgeman County' }, title_h = 27,
    title = function(y, name, note) text(name, PAD, y + 16, 15.5, 'E8AE6E', 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, 'B0977C', 'r', false, 'Lato') end F.hills(#name, y + 23, 1.6, y + 26, 'E0904A', 0.9, 30, true) end,
    -- çit tahtaları
    bar = F.cells(7, function(x, y, h, c, a, i) local k = i * 5 % 3 * 0.8 poly({ x, y + 2.4 + k, x + 2.6, y + k - 0.4, x + 5.2, y + 2.4 + k, x + 5.2, y + h, x, y + h }, c, a) rect(x - 0.9, y + 6, 7, 1.2, a == 1 and '2A1A10' or c, a * 0.8) end, '4E3C2E', 0.99),
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '5A2A22' }, { 0.5, 'E8743A' }, { 1, 'FFD27A' } }) dot(262, 146, 30, 'FFF0B8') glow(262, 146, 130, 'FFE08A', 0.7) for i = 0, 7 do oval(180 + i * 37, 40 + i * 23 % 56, 54, 3.4, i % 2 == 0 and 'F8A45A' or '8E3E2C', 0.5) end F.blob({ -20, 220, -20, 172, 120, 168, 260, 162, 360, 154, 450, 160, 450, 220 }, blk)
        F.tree(366, 160, 1.9, blk, blk) for i, q in ipairs({ { 338, 94 }, { 392, 88 }, { 366, 66 } }) do dot(q[1], q[2], 20, blk) end poly({ 322, 160, 322, 146, 328, 142, 334, 146, 334, 160 }, blk) F.man(306, 162, 1.05, blk, { hat = true, coat = true }) F.house(198, 168, 40, 19, blk, blk, 'FFC86A') line({ 226, 144, 226, 132 }, blk, 5) local t = second() for i = 0, 3 do dot(226 + i * 5 + math.sin(t / 4 + i) * 2, 128 - i * 8, 3 + i * 1.6, blk, 0.4) end
        for i, x in ipairs({ 24, 68, 112 }) do F.horse(x + 8, 190, 0.5, blk, blk, { hat = true }) end F.stamp(PAD - 2, 72, { size = 58, c = 'FFF0D0', c2 = 'FFD27A', c3 = 'FFE9C8' })
    end, paper = F.fade('38241A', '180F0A'),
}
